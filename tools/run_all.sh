#!/usr/bin/env bash
# Re-run every notebook in place. Fails if any notebook raises an error,
# which includes the built-in checks (assert statements).
set -euo pipefail
cd "$(dirname "$0")/.."
for nb in notebooks/*/*.ipynb; do
  echo "Running $nb"
  jupyter nbconvert --to notebook --execute --inplace "$nb"
done
echo "All notebooks ran and their checks passed."
