#!/bin/bash
mkdir -p .claude/tmp
{
  echo "# State Snapshot ($(date))"
  git status -s
} > .claude/tmp/pre-compact-state.md