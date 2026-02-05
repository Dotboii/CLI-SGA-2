#!/bin/bash

FILE="input.txt"

# Check if file exists
if [ ! -f "$FILE" ]; then
    echo "Error: $FILE not found."
    exit 1
fi

# 1. Clean the text: convert to lowercase, remove punctuation, and put each word on a new line
# We use 'tr' to replace spaces/punctuation with newlines, then 'tr' again to lowercase
words=$(tr -sc '[:alnum:]' '\n' < "$FILE" | tr '[:upper:]' '[:lower:]' | grep -v '^$')

# 2. Find the Longest Word
longest=$(echo "$words" | awk '{ print length, $0 }' | sort -rn | head -1 | cut -f2- -d' ')

# 3. Find the Shortest Word
shortest=$(echo "$words" | awk '{ print length, $0 }' | sort -n | head -1 | cut -f2- -d' ')

# 4. Calculate Average Word Length
average=$(echo "$words" | awk '{ sum += length($0); n++ } END { if (n > 0) print sum / n; else print 0 }')

# 5. Count Total Number of Unique Words
unique_count=$(echo "$words" | sort | uniq | wc -l)

# Display Results
echo "--- Text Analysis Metrics ---"
echo "Longest Word:       $longest"
echo "Shortest Word:      $shortest"
echo "Average Word Length: $average"
echo "Unique Word Count:   $unique_count"
