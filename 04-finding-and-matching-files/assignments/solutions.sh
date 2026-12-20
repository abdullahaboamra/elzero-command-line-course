#!/bin/bash
# Section 04 Assignments (Lessons 19 - 22): Finding and Matching Files
# Run from inside 04-finding-and-matching-files/assignments/

shopt -s expand_aliases

echo "=== Setup: Creating Matching-Practice ==="
mkdir -p Matching-Practice
cd Matching-Practice || exit 1
touch index.html about.html main.css app.js
touch note1.txt note2.txt note10.txt
touch a.txt b.txt c.txt
mkdir -p docs
touch docs/guide.txt

echo ""
echo "=== Assignment 01: Wildcard (*) ==="
echo "-- .html files --"
ls *.html
echo "-- Starting with note --"
ls note*
echo "-- .txt files in current directory --"
ls *.txt

echo ""
echo "=== Assignment 02: Single Character (?) ==="
ls note?.txt

echo ""
echo "=== Assignment 03: Specific Characters ([...]) ==="
echo "-- a.txt and c.txt only --"
ls [ac].txt
echo "-- a through c --"
ls [a-c].txt

echo ""
echo "=== Assignment 04: Find Files ==="
echo "-- Find guide.txt --"
find . -name "guide.txt"
echo "-- Find all .txt files recursively --"
find . -name "*.txt"

echo ""
echo "=== Assignment 05: Aliases ==="
alias showall='ls -la'
showall

alias findnotes='find . -name "note*.txt"'
findnotes
