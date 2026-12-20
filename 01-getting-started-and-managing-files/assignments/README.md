# Section 01: Assignments — Getting Started and Managing Files

**Lessons:** 1 – 8  
**Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line)

---

## Assignment 01 — Preparing the Practice Workspace (تجهيز مكان التدريب)

**Requirements:**
- Display the current working directory path.
- Create a directory named `Command-Line-Practice`.
- Navigate into the directory.
- Display the current working directory path again to verify you are inside it.

**Solution:**
```bash
pwd
mkdir Command-Line-Practice
cd Command-Line-Practice
pwd
```

---

## Assignment 02 — Creating Project Files (إنشاء ملفات المشروع)

**Requirements (inside `Command-Line-Practice`):**
- Create a directory named `Website`.
- Navigate into `Website`.
- Create three directories in a single command: `css`, `js`, `images`.
- Create three files in a single command: `index.html`, `about.html`, `notes.txt`.
- List the existing files and directories.

**Solution:**
```bash
mkdir Website
cd Website
mkdir css js images
touch index.html about.html notes.txt
ls
```

**Expected Output:**
```text
about.html  css  images  index.html  js  notes.txt
```

---

## Assignment 03 — Navigating Between Directories (التنقل بين المجلدات)

**Requirements (starting inside `Website`):**
- Enter the `css` directory and create a file named `main.css`.
- Return to the `Website` directory.
- Enter the `js` directory and create a file named `main.js`.
- Return to the `Website` directory.
- Display the contents of both `css` and `js` without entering them.

**Solution:**
```bash
cd css
touch main.css
cd ..

cd js
touch main.js
cd ..

ls css js
```

**Expected Output:**
```text
css:
main.css

js:
main.js
```

---

## Assignment 04 — Copying Files and Directories (نسخ الملفات والمجلدات)

**Requirements (starting inside `Website`):**
- Create a directory named `backup`.
- Copy `index.html` into `backup` while keeping the original file.
- Copy `about.html` in the same location as `contact.html`.
- Copy the `css` directory with all its contents into `backup`.
- Display the contents of `backup`.

**Solution:**
```bash
mkdir backup
cp index.html backup/
cp about.html contact.html
cp -r css backup/      # -r = Recursive (copy directory & its contents)
ls backup
```

**Expected Output:**
```text
css  index.html
```

---

## Assignment 05 — Moving and Renaming (النقل وتغيير الأسماء)

**Requirements (starting inside `Website`):**
- Rename `notes.txt` to `todo.txt`.
- Create a directory named `docs`.
- Move `todo.txt` into the `docs` directory.
- Rename the `images` directory to `imgs`.
- Rename `main.css` inside `css` to `style.css`.

**Solution:**
```bash
mv notes.txt todo.txt
mkdir docs
mv todo.txt docs/
mv images imgs
mv css/main.css css/style.css
```

---

## Assignment 06 — Cleaning Up the Project (تنظيف المشروع)

**Requirements (starting inside `Website`):**
- Delete `contact.html`.
- Delete the empty `imgs` directory using the command dedicated to empty directories.
- Delete the `backup` directory with all its contents.
- Display the contents of `Website` after cleanup.

> **Note:** Only run delete commands on the practice files created in these assignments.

**Solution:**
```bash
rm contact.html
rmdir imgs
rm -r backup           # -r = Recursive (delete directory & its contents)
ls
```

**Expected Output:**
```text
about.html  css  docs  index.html  js
```

**Final Project Tree:**
```text
Command-Line-Practice/
└── Website/
    ├── about.html
    ├── css/
    │   └── style.css
    ├── docs/
    │   └── todo.txt
    ├── index.html
    └── js/
        └── main.js
```
