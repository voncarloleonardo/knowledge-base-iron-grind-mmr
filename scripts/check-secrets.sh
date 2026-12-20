#!/usr/bin/env bash
# check-secrets.sh: blocks text that looks like a password, API key or token.
#
# Two ways it runs:
#   1. Claude Code hook (no arguments): reads the hook's JSON on stdin and
#      exits 2 to block the write if it finds a secret.
#   2. Git pre-commit hook: check-secrets.sh FILE...  exits 1 if any file
#      holds a secret.
#
# Skipped: .env files (secrets belong there, and .gitignore keeps them out of
# git), this script itself, and any line containing "secret-check:allow".

export LC_ALL=C.UTF-8
# Fail closed: if the matcher can't run, block rather than silently pass.
if ! echo x | grep -qP 'x' 2>/dev/null; then
  echo "check-secrets.sh can't run (grep -P unavailable), so the change is blocked." >&2
  exit 2
fi

# Known key formats (OpenAI/Anthropic, AWS, GitHub, Slack, Google, private keys, JWTs such as n8n API keys).
KNOWN='sk-(ant-)?[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{22,}|xox[abprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY-----|eyJ[A-Za-z0-9_-]{10,}\.eyJ[A-Za-z0-9_-]{10,}'
# name = value, e.g. api_key: "abc123...". Ignores values that read from the environment.
GENERIC='(?i)(api[_-]?key|secret|token|passw(or)?d)["'"'"']?\s*[:=]\s*["'"'"']?(?!process\.env|os\.environ|env\.)[A-Za-z0-9_/+.-]{12,}'

skip_path() {
  case "$1" in
    *.env|*.env.*|*/.env|*check-secrets.sh) return 0 ;;
  esac
  return 1
}

# Prints the line numbers of suspected secrets in the text on stdin.
find_secrets() {
  grep -v 'secret-check:allow' | grep -nP -- "$KNOWN|$GENERIC" | cut -d: -f1
}

if [ "$#" -eq 0 ]; then
  input=$(cat)
  path=$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*:[[:space:]]*"//; s/"$//')
  skip_path "${path//\\\\//}" && exit 0
  # Undo JSON escaping of quotes and newlines before matching.
  hits=$(printf '%s' "$input" | sed 's/\\"/"/g; s/\\n/\n/g' | find_secrets)
  if [ -n "$hits" ]; then
    echo "Blocked by check-secrets.sh: this edit to ${path:-a file} contains what looks like a password, API key or token. Don't write secrets into files; say where the secret lives (e.g. 'stored in n8n credentials') or read it from an environment variable. If this is a false alarm, add 'secret-check:allow' to that line." >&2
    exit 2
  fi
  exit 0
fi

found=0
for f in "$@"; do
  [ -f "$f" ] || continue
  skip_path "$f" && continue
  hits=$(find_secrets < "$f")
  if [ -n "$hits" ]; then
    echo "Possible secret in $f, line(s): $(echo $hits | tr ' ' ',')" >&2
    found=1
  fi
done
if [ "$found" -eq 1 ]; then
  echo "Commit blocked by check-secrets.sh. Remove the secret, or add 'secret-check:allow' to the line if it's a false alarm." >&2
  exit 1
fi
exit 0
