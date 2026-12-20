# Section 02: Assignments — Working With File Contents

**Lessons:** 9 – 13  
**Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line)

---

## Assignment 01 — Writing File Contents (كتابة محتوى ملف)

**Requirements:**
- Create a file named `courses.txt` containing the following names in the exact same order:
  `Python`, `HTML`, `CSS`, `JavaScript`, `Bash`
- Use `>` for the first line and `>>` to append the remaining lines.
- Display the full contents of the file.

**Solution:**
```bash
echo "Python" > courses.txt
echo "HTML" >> courses.txt
echo "CSS" >> courses.txt
echo "JavaScript" >> courses.txt
echo "Bash" >> courses.txt

cat courses.txt
```

**Expected Output:**
```text
Python
HTML
CSS
JavaScript
Bash
```

---

## Assignment 02 — Viewing Parts of a File (عرض أجزاء من الملف)

**Requirements (from `courses.txt`):**
- Display the first two lines.
- Display the last two lines.
- Display the number of lines.

**Solution:**
```bash
head -n 2 courses.txt   # -n = Number of lines (first 2)
tail -n 2 courses.txt   # -n = Number of lines (last 2)
wc -l courses.txt       # wc = Word Count, -l = Lines
```

**Expected Output:**
```text
# First 2 lines
Python
HTML

# Last 2 lines
JavaScript
Bash

# Line count
5 courses.txt
```

---

## Assignment 03 — Searching Inside a File (البحث داخل الملف)

**Requirements:**
- Display the line containing `JavaScript`.
- Search for `python` ignoring case sensitivity.
- Display the lines containing the lowercase letter `a`.

**Solution:**
```bash
grep "JavaScript" courses.txt
grep -i "python" courses.txt   # -i = Ignore case
grep "a" courses.txt
```

**Expected Output:**
```text
# Contains "JavaScript"
JavaScript

# Case-insensitive "python"
Python

# Contains lowercase "a"
JavaScript
Bash
```

---

## Assignment 04 — Sorting and Saving Content (ترتيب المحتوى وحفظه)

**Requirements:**
- Sort the contents of `courses.txt` alphabetically.
- Save the result in a new file named `sorted-courses.txt`.
- Display the new file.
- Keep the original file's contents unchanged.

**Solution:**
```bash
sort courses.txt > sorted-courses.txt
cat sorted-courses.txt
```

**Expected Output:**
```text
Bash
CSS
HTML
JavaScript
Python
```

---

## Assignment 05 — Connecting Commands With Pipes (ربط الأوامر)

**Requirements:**
- Search for lines containing the lowercase letter `a`.
- Sort the resulting lines.
- Save them into `filtered-courses.txt`.
- Execute the previous three steps in a single line using Pipes (`|`) and output redirection (`>`).
- In a separate command, display the count of matching lines directly using a Pipe.

**Solution:**
```bash
grep "a" courses.txt | sort > filtered-courses.txt
cat filtered-courses.txt

grep "a" courses.txt | wc -l    # wc = Word Count, -l = Lines
```

**Expected Output:**
```text
# filtered-courses.txt
Bash
JavaScript

# Matching line count
2
```
