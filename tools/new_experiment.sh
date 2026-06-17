#!/bin/bash
# Create a new experiment folder from template
# Usage: ./tools/new_experiment.sh "short-description"

set -euo pipefail

if [ -z "${1:-}" ]; then
    echo 'Usage: ./tools/new_experiment.sh "short-description"'
    echo 'Example: ./tools/new_experiment.sh "density-without-latin"'
    exit 1
fi

DATE=$(date +%Y-%m-%d)
DESCRIPTION=$1

# Find next experiment number for today
EXISTING=$(ls -d experiments/EXP_${DATE}_* 2>/dev/null | wc -l)
NEXT_NUM=$(printf "%03d" $((EXISTING + 1)))

EXP_NAME="EXP_${DATE}_${NEXT_NUM}_${DESCRIPTION}"
EXP_PATH="experiments/${EXP_NAME}"

# Copy template
cp -r experiments/_template "${EXP_PATH}"

# sed -i differs between GNU (Linux) and BSD (macOS). Detect once.
sed_inplace() {
    if sed --version >/dev/null 2>&1; then
        sed -i "$@"        # GNU
    else
        sed -i "" "$@"     # BSD/macOS
    fi
}

# Replace placeholder in metadata.yaml
sed_inplace "s/EXP_YYYY-MM-DD_NNN/${EXP_NAME}/g" "${EXP_PATH}/metadata.yaml"

# Replace [Experiment ID] in all text files
find "${EXP_PATH}" \( -name "*.md" -o -name "*.yaml" -o -name "*.mermaid" \) -print0 |
while IFS= read -r -d '' file; do
    sed_inplace "s/\[Experiment ID\]/${EXP_NAME}/g" "$file"
done

# Create assets directory
mkdir -p "${EXP_PATH}/transcripts/raw_assets"
touch "${EXP_PATH}/transcripts/raw_assets/.gitkeep"

echo "✓ Created: ${EXP_PATH}"
echo ""
echo "Next steps:"
echo "  1. Fill metadata.yaml (especially hypothesis)"
echo "  2. Write hypothesis.md"
echo "  3. Run your experiment"
echo "  4. Save transcript to transcripts/raw.md"
echo "  5. Generate analysis layers"
