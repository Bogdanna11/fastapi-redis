#!/bin/bash
set -e
echo "starting API test..."
read -p "Enter key:" key
read -p "Enter value:" value
BASE_URL="http://localhost/api"
echo ""
echo "sending POST request..."
curl -s -X POST "${BASE_URL}/cache?key=${key}&value=${value}"
echo ""
echo ""
echo "sending GET requests..."
curl -s "${BASE_URL}/cache?key=${key}"
echo ""
echo "test complete"

