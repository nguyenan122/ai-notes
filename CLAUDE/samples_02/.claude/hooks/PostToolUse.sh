#!/bin/bash
BRANCH=$(git branch --show-current 2>/dev/null)
if [[ "$BRANCH" == feat/* || "$BRANCH" == fix/* ]]; then
  git add -A
  git commit -m "wip: auto-save after claude edit" --no-verify >/dev/null 2>&1
fi