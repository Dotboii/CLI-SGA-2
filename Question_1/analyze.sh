#!/bin/bash

# Check if exactly one argument is provided
if [ "$#" -ne 1 ]; then
    echo "Error: Invalid argument count. Please provide exactly one path."
    exit 1
fi

PATH_ARG=$1

# Check if the path exists
if [ ! -e "$PATH_ARG" ]; then
    echo "Error: Path '$PATH_ARG' does not exist."
    exit 1
fi

# Check if the argument is a file
if [ -f "$PATH_ARG" ]; then
    echo "Processing File: $PATH_ARG"
    wc "$PATH_ARG"

# Check if the argument is a directory
elif [ -d "$PATH_ARG" ]; then
    echo "Processing Directory: $PATH_ARG"
    
    # Total number of files (excluding directories)
    TOTAL_FILES=$(find "$PATH_ARG" -maxdepth 1 -type f | wc -l)
    echo "Total number of files: $TOTAL_FILES"
    
    # Number of .txt files
    TXT_FILES=$(find "$PATH_ARG" -maxdepth 1 -type f -name "*.txt" | wc -l)
    echo "Number of .txt files: $TXT_FILES"

else
    echo "Error: Path is neither a regular file nor a directory."
fi
