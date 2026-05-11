#!/usr/bin/env bash

LOG="${1:?Usage: $0 <nginx-access.log>}"

top5() { sort | uniq -c | sort -rn | head -5 | awk '{printf "  %-40s %s requests\n", $2, $1}'; }

echo "Top 5 IP addresses with the most requests:"
awk '{print $1}' "$LOG" | top5

echo -e "\nTop 5 most requested paths:"
awk '{print $7}' "$LOG" | top5

echo -e "\nTop 5 response status codes:"
awk '{print $9}' "$LOG" | top5

echo -e "\nTop 5 user agents:"
awk -F'"' '{print $6}' "$LOG" | top5
