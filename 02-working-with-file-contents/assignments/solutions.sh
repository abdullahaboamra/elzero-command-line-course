#!/bin/bash
# Section 02 Assignments (Lessons 9 - 13): Working With File Contents
# Run from inside 02-working-with-file-contents/assignments/

echo "=== Assignment 01: Write & Display courses.txt ==="
echo "Python" > courses.txt
echo "HTML" >> courses.txt
echo "CSS" >> courses.txt
echo "JavaScript" >> courses.txt
echo "Bash" >> courses.txt
cat courses.txt

echo ""
echo "=== Assignment 02: View Parts of courses.txt ==="
echo "-- First 2 lines --"
head -n 2 courses.txt
echo "-- Last 2 lines --"
tail -n 2 courses.txt
echo "-- Line count --"
wc -l courses.txt

echo ""
echo "=== Assignment 03: Search Inside courses.txt ==="
echo "-- Exact match: JavaScript --"
grep "JavaScript" courses.txt
echo "-- Case-insensitive: python --"
grep -i "python" courses.txt
echo "-- Contains lowercase 'a' --"
grep "a" courses.txt

echo ""
echo "=== Assignment 04: Sort & Save to sorted-courses.txt ==="
sort courses.txt > sorted-courses.txt
cat sorted-courses.txt

echo ""
echo "=== Assignment 05: Pipes & Redirection ==="
grep "a" courses.txt | sort > filtered-courses.txt
echo "-- filtered-courses.txt --"
cat filtered-courses.txt
echo "-- Matching lines count --"
grep "a" courses.txt | wc -l
