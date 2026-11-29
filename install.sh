#!/bin/bash
# Copyright (c) 2026-present, Marco Tusa.
# SPDX-License-Identifier: MIT
# Makes Claude Code on this machine read the profile in every project: adds
# an import of PROFILE.md to ~/.claude/CLAUDE.md (once; the rest of that
# file is kept as it is).
set -euo pipefail
dir=$(cd "$(dirname "$0")" && pwd)
line="@$dir/PROFILE.md"
mkdir -p "$HOME/.claude"
file="$HOME/.claude/CLAUDE.md"
touch "$file"
if grep -qxF "$line" "$file"; then
  echo "already set up: $file imports $dir/PROFILE.md"
else
  printf '\n# Working profile shared across machines (github.com/Tusamarco/clio)\n%s\n' \
    "$line" >> "$file"
  echo "added to $file: $line"
fi
