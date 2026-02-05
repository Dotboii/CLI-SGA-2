#!/bin/bash

INPUT_FILE="emails.txt"
VALID_FILE="valid.txt"
INVALID_FILE="invalid.txt"

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: $INPUT_FILE not found."
    exit 1
fi

echo "Processing emails..."

# 1. Extract valid emails, sort them, remove duplicates, and save to valid.txt
# Regex Explanation:
# ^[a-zA-Z0-9]+  : Starts with one or more letters or digits
# @              : Followed by an @ symbol
# [a-zA-Z]+      : Followed by one or more letters (domain name)
# \.com$         : Ends exactly with .com
grep -E "^[a-zA-Z0-9]+@[a-zA-Z]+\.com$" "$INPUT_FILE" | sort | uniq > "$VALID_FILE"

# 2. Extract invalid emails and save to invalid.txt
# We use -v (invert match) to find lines that DO NOT match the valid pattern
grep -v -E "^[a-zA-Z0-9]+@[a-zA-Z]+\.com$" "$INPUT_FILE" > "$INVALID_FILE"

echo "Done!"
echo "Valid emails saved to: $VALID_FILE"
echo "Invalid emails saved to: $INVALID_FILE"

# Display counts for verification
echo "--------------------------------"
echo "Count of Unique Valid Emails: $(wc -l < "$VALID_FILE")"
echo "Count of Invalid Emails: $(wc -l < "$INVALID_FILE")"
