# Section 04: Assignments — Finding and Matching Files

**Lessons:** 19 – 22  
**Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line)

---

## Setup

Create the practice directory and files once, then execute the assignments in order:

```bash
mkdir Matching-Practice
cd Matching-Practice
touch index.html about.html main.css app.js
touch note1.txt note2.txt note10.txt
touch a.txt b.txt c.txt
mkdir docs
touch docs/guide.txt
```

---

## Assignment 01 — Using the `*` Wildcard (استخدام النجمة)

**Requirements (using `*`):**
- List files with the `.html` extension.
- List files whose names start with `note`.
- List files with the `.txt` extension in the current directory only.

**Solution:**
```bash
ls *.html
ls note*
ls *.txt
```

**Expected Output:**
```text
# ls *.html
about.html  index.html

# ls note*
note1.txt  note10.txt  note2.txt

# ls *.txt
a.txt  b.txt  c.txt  note1.txt  note10.txt  note2.txt
```

---

## Assignment 02 — Matching a Single Character (مطابقة حرف واحد)

**Requirements:**
- List files whose names start with `note`, followed by **one character only**, then `.txt`.
- Output must show `note1.txt` and `note2.txt`, and **must not** show `note10.txt`.

**Solution:**
```bash
ls note?.txt
```

**Expected Output:**
```text
note1.txt  note2.txt
```

---

## Assignment 03 — Matching Specific Characters (مطابقة حروف محددة)

**Requirements (using square brackets `[...]`):**
- List `a.txt` and `c.txt` only in a single command.
- List files whose name is a single letter from `a` to `c` with the `.txt` extension.

**Solution:**
```bash
ls [ac].txt
ls [a-c].txt
```

**Expected Output:**
```text
# ls [ac].txt
a.txt  c.txt

# ls [a-c].txt
a.txt  b.txt  c.txt
```

---

## Assignment 04 — Searching Inside Directories (البحث داخل المجلدات)

**Requirements (using `find`):**
- Search for `guide.txt` starting from the current directory.
- Search for all `.txt` files including those inside subdirectories.

**Solution:**
```bash
find . -name "guide.txt"   # -name = Name pattern
find . -name "*.txt"       # -name = Name pattern
```

**Expected Output:**
```text
# find . -name "guide.txt"
./docs/guide.txt

# find . -name "*.txt"
./a.txt
./b.txt
./c.txt
./docs/guide.txt
./note1.txt
./note10.txt
./note2.txt
```

---

## Assignment 05 — Creating Command Aliases (إنشاء اسم مستعار)

**Requirements:**
- Create an alias named `showall` that lists files with details including hidden files, then use it.
- Create an alias named `findnotes` that searches for files starting with `note` and ending with `.txt`, then use it.

**Solution:**
```bash
alias showall='ls -la'                       # -l = Long format, -a = All
showall

alias findnotes='find . -name "note*.txt"'   # -name = Name pattern
findnotes
```

> **Note:** Aliases defined in the terminal only last for the current session unless saved in `~/.bashrc` or `~/.bash_profile`.
