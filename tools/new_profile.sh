#!/bin/bash
# Create a new agent profile from template
# Usage: ./tools/new_profile.sh "descriptive-name"

set -euo pipefail

if [ -z "${1:-}" ]; then
    echo 'Usage: ./tools/new_profile.sh "descriptive-name"'
    echo 'Example: ./tools/new_profile.sh "socratic-questioner"'
    exit 1
fi

NAME=$1
DATE=$(date +%Y-%m-%d)

# Find next profile number
EXISTING=$(ls agents/profiles/PRF_*.yaml 2>/dev/null | wc -l)
NEXT_NUM=$(printf "%03d" $((EXISTING + 1)))

FILE_NAME="PRF_${NEXT_NUM}_${NAME}.yaml"
FILE_PATH="agents/profiles/${FILE_NAME}"

cp agents/profiles/_template.yaml "${FILE_PATH}"

# sed -i differs between GNU (Linux) and BSD (macOS). Detect once.
sed_inplace() {
    if sed --version >/dev/null 2>&1; then
        sed -i "$@"        # GNU
    else
        sed -i "" "$@"     # BSD/macOS
    fi
}

# Replace placeholders
sed_inplace "s/PRF_XXX/PRF_${NEXT_NUM}/g" "${FILE_PATH}"
sed_inplace "s/YYYY-MM-DD/${DATE}/g" "${FILE_PATH}"

echo "✓ Created: ${FILE_PATH}"
echo "  Edit the file to configure the agent profile."
