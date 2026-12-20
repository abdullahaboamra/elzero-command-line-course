#!/bin/bash
# Section 03 Assignments (Lessons 14 - 18): Working Efficiently in the Terminal
# Run from inside 03-working-efficiently-in-terminal/assignments/

echo "=== Assignment 01: Hidden Files ==="
touch notes.txt
touch .settings
echo "-- Normal ls --"
ls
echo "-- Include hidden (ls -a) --"
ls -a
echo "-- Detailed with hidden (ls -la) --"
ls -la

echo ""
echo "=== Assignment 02: Paths With Spaces (without cd) ==="
mkdir -p "My Notes"
touch "My Notes/daily.txt"
echo "Keep Learning" > "My Notes/daily.txt"
ls "My Notes"
cat "My Notes/daily.txt"

echo ""
echo "=== Assignment 03: Keyboard Shortcuts (Interactive) ==="
mkdir -p Frontend-Development
echo "Interactive steps: cd Fron<Tab>, press Up Arrow, then Ctrl+U (or Ctrl+C) to clear."

echo ""
echo "=== Assignment 04: Command History ==="
# Note: 'history' is disabled by default in non-interactive scripts
echo "Run interactively: history"
echo "Run interactively: history | grep \"mkdir\""

echo ""
echo "=== Assignment 05: Multiple Commands ==="
rm -rf Success-Test
mkdir Success-Test && echo "Directory Created"
mkdir Success-Test || echo "Creation Failed"
pwd ; ls
