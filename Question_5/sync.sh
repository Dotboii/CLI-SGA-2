#!/bin/bash

DIR_A="dirA"
DIR_B="dirB"

# 1. Validate both directories exist
if [ ! -d "$DIR_A" ] || [ ! -d "$DIR_B" ]; then
    echo "Error: Both $DIR_A and $DIR_B must exist."
    exit 1
fi

echo "--- Comparing $DIR_A and $DIR_B ---"

# 2. List files present only in dirA
echo -e "\nFiles present ONLY in $DIR_A:"
comm -23 <(ls "$DIR_A" | sort) <(ls "$DIR_B" | sort)

# 3. List files present only in dirB
echo -e "\nFiles present ONLY in $DIR_B:"
comm -13 <(ls "$DIR_A" | sort) <(ls "$DIR_B" | sort)

# 4. For files in both, check if contents match
echo -e "\n--- Content Comparison for Shared Files ---"
# Get list of files present in both directories
shared_files=$(comm -12 <(ls "$DIR_A" | sort) <(ls "$DIR_B" | sort))

for file in $shared_files; do
    if cmp -s "$DIR_A/$file" "$DIR_B/$file"; then
        echo "[MATCH] $file: Contents are identical."
    else
        echo "[MISMATCH] $file: Contents are different."
    fi
done
