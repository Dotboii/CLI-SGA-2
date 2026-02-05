#!/bin/bash

# 1. Check if a filename was provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <log_file_name>"
    exit 1
fi

LOGFILE=$1

# 2. Validate that the file exists and is readable
if [ ! -r "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' does not exist or is not readable."
    exit 1
fi

# 3. Count entries using grep and wc
TOTAL=$(wc -l < "$LOGFILE")
INFO_COUNT=$(grep -c "INFO" "$LOGFILE")
WARN_COUNT=$(grep -c "WARNING" "$LOGFILE")
ERR_COUNT=$(grep -c "ERROR" "$LOGFILE")

# 4. Find the most recent ERROR message (the last one in the file)
RECENT_ERROR=$(grep "ERROR" "$LOGFILE" | tail -n 1)

# Display results to screen
echo "--- Log Analysis Results ---"
echo "Total Entries: $TOTAL"
echo "INFO: $INFO_COUNT | WARNING: $WARN_COUNT | ERROR: $ERR_COUNT"
echo "Latest Error: ${RECENT_ERROR:-"None found"}"

# 5. Generate report file named logsummary_<date>.txt
REPORT_DATE=$(date +%Y-%m-%d)
REPORT_FILE="logsummary_$REPORT_DATE.txt"

{
    echo "Log Summary Report - Generated on $(date)"
    echo "------------------------------------------"
    echo "Source File: $LOGFILE"
    echo "Total Entries: $TOTAL"
    echo "INFO messages: $INFO_COUNT"
    echo "WARNING messages: $WARN_COUNT"
    echo "ERROR messages: $ERR_COUNT"
    echo "Most Recent Error: ${RECENT_ERROR:-"N/A"}"
} > "$REPORT_FILE"

echo "Report saved to: $REPORT_FILE"
