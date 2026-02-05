#!/bin/bash

FILE="marks.txt"

# Verify file exists
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

passed_all_count=0
failed_one_count=0

echo "--- Students who Passed in ALL subjects ---"
# Loop through each line, splitting by comma
while IFS=, read -r roll name m1 m2 m3; do
    fail_count=0
    
    # Check each subject (Passing is 33)
    (( m1 < 33 )) && (( fail_count++ ))
    (( m2 < 33 )) && (( fail_count++ ))
    (( m3 < 33 )) && (( fail_count++ ))
    
    # Categorize results
    if [ "$fail_count" -eq 0 ]; then
        echo "$name (Roll: $roll)"
        (( passed_all_count++ ))
    fi
done < "$FILE"

echo -e "\n--- Students who Failed in exactly ONE subject ---"
while IFS=, read -r roll name m1 m2 m3; do
    fail_count=0
    (( m1 < 33 )) && (( fail_count++ ))
    (( m2 < 33 )) && (( fail_count++ ))
    (( m3 < 33 )) && (( fail_count++ ))
    
    if [ "$fail_count" -eq 1 ]; then
        echo "$name (Roll: $roll)"
        (( failed_one_count++ ))
    fi
done < "$FILE"

echo -e "\n--- Summary ---"
echo "Passed All: $passed_all_count"
echo "Failed Exactly One: $failed_one_count"
