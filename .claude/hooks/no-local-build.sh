#!/bin/bash
# Block local builds in microset: builds run on sk24 via `ssh sk24 build-microset test|web`.
# shortcut: matches a build tool at the start of a command segment only; scripts that hide a build are not caught. Upgrade to an allowlist if something slips through.
cmd=$(jq -r '.tool_input.command // ""')
echo "$cmd" | grep -Eq '^[[:space:]]*ssh[[:space:]]' && exit 0
if echo "$cmd" | grep -Eq '(^|[;&|(]|&&|\|\|)[[:space:]]*(go|npm|npx|pnpm|yarn|vite|tsc|vitest|make)([[:space:]]|$)'; then
  echo "Blocked: no local builds in microset. Run on sk24: ssh sk24 build-microset test|web" >&2
  exit 2
fi
exit 0
