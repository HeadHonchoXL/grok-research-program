#!/usr/bin/env bash
# Fetch a URL and print it as plain text on one line (tags stripped, whitespace collapsed).
curl -sL --compressed -A "Mozilla/5.0 grok-research-program" "$1" | python3 -c '
import sys, re, html
t = sys.stdin.read()
t = re.sub(r"(?is)<(script|style)[^>]*>.*?</\1>", " ", t)
t = re.sub(r"(?s)<[^>]+>", " ", t)
t = html.unescape(t)
print(re.sub(r"\s+", " ", t))'
