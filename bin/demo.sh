#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

source "$PROJECT_ROOT/src/math_utils.sh"
source "$PROJECT_ROOT/src/text_utils.sh"

echo "Sum: $(sum_numbers 2 4 6)"
echo "Factorial: $(factorial 5)"
echo "Slug: $(slugify ' GitHub Actions CI Lab ' )"
