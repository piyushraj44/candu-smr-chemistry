#!/usr/bin/env bash
# Re-run every notebook in place. Fails if any notebook raises an error,
# which includes the built-in checks (assert statements).
set -euo pipefail
cd "$(dirname "$0")/.."
for nb in notebooks/*/*.ipynb; do
  # OpenMC notebooks need OpenMC, which isn't on PyPI; run them in Colab instead
  if grep -q '"import openmc' "$nb" && ! python -c "import openmc" 2>/dev/null; then
    echo "Skipping $nb (needs OpenMC; open it in Colab)"
    continue
  fi
  echo "Running $nb"
  jupyter nbconvert --to notebook --execute --inplace "$nb"
done
echo "All notebooks ran and their checks passed."
