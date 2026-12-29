#!/bin/bash

echo "Checking Markdown documentation..."

empty_files=$(find . -type f -name "*.md" \
  -not -path "./.git/*" -empty)

if [ -n "$empty_files" ]; then
    echo "ERROR: Empty Markdown files found:"
    echo "$empty_files"
    exit 1
fi

total_files=$(find . -type f -name "*.md" \
  -not -path "./.git/*" | wc -l)

echo "SUCCESS: All $total_files Markdown files contain content."
