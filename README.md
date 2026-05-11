# Nginx Log Analyser

A simple shell script to analyze nginx access logs from the command line.

## Usage

```bash
chmod +x analyze_logs.sh
./analyze_logs.sh nginx-access.log
```

## Output

- Top 5 IP addresses with the most requests
- Top 5 most requested paths
- Top 5 response status codes
- Top 5 user agents

## Requirements

- `bash`, `awk`, `sort`, `uniq` — available by default on Linux/macOS

## Log Format

Expects standard nginx combined log format:

```
IP - - [date] "METHOD /path HTTP/1.1" status size "referrer" "user-agent"
``` https://roadmap.sh/projects/nginx-log-analyser
