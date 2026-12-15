#!/usr/bin/env bash
# Put the demo back to its starting state so every rehearsal is identical.
# Restores from scripts/pristine/, so it works whether or not anything is committed.
set -euo pipefail
cd "$(dirname "$0")/.."

cp scripts/pristine/cart.py.orig src/cart.py
cp scripts/pristine/test_cart.py.orig tests/test_cart.py
cp scripts/pristine/ci.txt.orig status/ci.txt
find reports -type f ! -name '.gitkeep' -delete
: > progress.md
rm -rf .pytest_cache src/__pycache__ tests/__pycache__

echo "Reset done. pytest should show 4 failed, 4 passed:"
python3 -m pytest -q 2>&1 | tail -1 || true
