#!/bin/bash
# Section 01 Assignments (Lessons 1 - 8): Getting Started and Managing Files
# Run from inside 01-getting-started-and-managing-files/assignments/

echo "=== Assignment 01: Prepare Practice Workspace ==="
rm -rf Command-Line-Practice
pwd
mkdir -p Command-Line-Practice
cd Command-Line-Practice || exit 1
pwd

echo ""
echo "=== Assignment 02: Create Project Files ==="
mkdir -p Website
cd Website || exit 1
mkdir -p css js images
touch index.html about.html notes.txt
ls

echo ""
echo "=== Assignment 03: Navigate Between Directories ==="
cd css || exit 1
touch main.css
cd ..

cd js || exit 1
touch main.js
cd ..

ls css js

echo ""
echo "=== Assignment 04: Copy Files and Directories ==="
mkdir -p backup
cp index.html backup/
cp about.html contact.html
cp -r css backup/
ls backup

echo ""
echo "=== Assignment 05: Move and Rename ==="
mv notes.txt todo.txt
mkdir -p docs
mv todo.txt docs/
mv images imgs
mv css/main.css css/style.css

echo ""
echo "=== Assignment 06: Clean Up Project ==="
rm contact.html
rmdir imgs
rm -r backup
ls
