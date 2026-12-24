#!/usr/bin/env bash
# Check the marketplace manifest and every plugin.
# Not --strict: plugins leave out "version" on purpose, so every commit is an update.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

claude plugin validate .
for plugin in plugins/*/; do
  claude plugin validate "$plugin"
done
