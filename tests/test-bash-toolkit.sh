#!/bin/bash
set -e

echo "Test 1: Directory size"
bash scripts/check-directory-size.sh -t 500 -d scripts

echo "Test 2: Log file"
echo "INFO Application started" > test.log
bash scripts/check-log.sh test.log
rm test.log

echo "Test 3: HTTP connection"
bash scripts/check-http.sh https://example.com

echo "All tests passed!"
