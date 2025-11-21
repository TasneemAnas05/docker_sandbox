#!/bin/bash
set -e

mkdir -p analysis

# Loop through all files in the 'logs/' directory.
# The '*' ensures we iterate over all entries.
for f in logs/*; do
  # Check if the current entry is a regular file before proceeding.
  [ -f "$f" ] || continue
  
  sha256sum "$f" >> analysis/hashes.txt
done

echo "Log analysis complete. Hashes saved in ./analysis/hashes.txt"