#!/bin/zsh
set -euo pipefail

token="$(security find-internet-password -s github.com -g 2>&1 | sed -n 's/^password: "\(.*\)"$/\1/p' | head -n 1)"

if [[ -z "${token}" ]]; then
  echo "Failed to read GitHub token from macOS Keychain for github.com" >&2
  exit 1
fi

exec docker run -i --rm \
  -e GITHUB_PERSONAL_ACCESS_TOKEN="${token}" \
  ghcr.io/github/github-mcp-server
