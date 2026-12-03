#!/usr/bin/env bash

# Test communication between the Alpine client and Nginx.
echo "Starting infrastructure validation..."

if ! response=$(docker exec test-client wget -qO- -T 5 http://web); then
    echo "FAIL: Unable to reach the Nginx web server."
    exit 1
fi

echo "PASS: HTTP request to web succeeded."

# Verify that Nginx serves the expected custom HTML.
if ! grep -Fq "Terraform deployment successful." <<< "$response"; then
    echo "FAIL: Expected page content was not found."
    exit 1
fi

echo "PASS: Expected HTML content was found."
echo "All infrastructure tests passed."
exit 0
