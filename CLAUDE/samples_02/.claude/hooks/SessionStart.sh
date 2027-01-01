#!/bin/bash
echo "=== Project Session Context ==="
echo "Branch: $(git branch --show-current 2>/dev/null)"
echo "Recent commits:"
git log -n 3 --oneline 2>/dev/null