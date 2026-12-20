# Section 03: Assignments — Working Efficiently in the Terminal

**Lessons:** 14 – 18  
**Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line)

---

## Assignment 01 — Viewing Hidden Files (عرض الملفات المخفية)

**Requirements:**
- Create a file named `notes.txt`.
- Create a hidden file named `.settings`.
- List the directory contents normally.
- List the contents again including hidden files.
- List the contents with full details including hidden files.

**Solution:**
```bash
touch notes.txt
touch .settings
ls              # List visible files
ls -a           # -a = All (including hidden files)
ls -la          # -l = Long format, -a = All (including hidden files)
```

---

## Assignment 02 — Handling Paths With Spaces (التعامل مع مسار فيه مسافات)

**Requirements (execute all steps without using `cd`):**
- Create a directory named `My Notes`.
- Create a file named `daily.txt` inside it.
- Write `Keep Learning` inside `daily.txt`.
- List the contents of `My Notes`.
- Display the contents of `daily.txt`.

**Solution:**
```bash
mkdir "My Notes"
touch "My Notes/daily.txt"
echo "Keep Learning" > "My Notes/daily.txt"
ls "My Notes"
cat "My Notes/daily.txt"
```

**Expected Output:**
```text
# ls "My Notes"
daily.txt

# cat "My Notes/daily.txt"
Keep Learning
```

---

## Assignment 03 — Keyboard Shortcuts (اختصارات الكيبورد)

**Requirements:**
- Create a directory named `Frontend-Development`.
- Enter the directory using autocomplete instead of typing the full name.
- Recall the last command using the keyboard.
- Clear the recalled command from the prompt line before executing it.

**Solution (Interactive Terminal Steps):**
```bash
# 1. Create the directory
mkdir Frontend-Development

# 2. Type prefix and press Tab to autocomplete, then Enter
cd Fron<Tab>

# 3. Press Up Arrow (↑) to recall the last command

# 4. Press Ctrl + U (or Ctrl + C) to clear the line without executing
```

---

## Assignment 04 — Searching Command History (البحث في سجل الأوامر)

**Requirements:**
- Display the command history.
- Display only the lines from history that contain `mkdir`.

**Solution:**
```bash
history
history | grep "mkdir"
```

---

## Assignment 05 — Running Multiple Commands (تنفيذ عدة أوامر)

**Requirements:**
- Create a directory named `Success-Test` and print `Directory Created` **only if** creation succeeds.
- Try creating the same directory again and print `Creation Failed` **if** the command fails.
- Display the current path followed by its contents using `;` in a single line.

**Solution:**
```bash
mkdir Success-Test && echo "Directory Created"
mkdir Success-Test || echo "Creation Failed"
pwd ; ls
```

**Expected Output:**
```text
Directory Created
mkdir: cannot create directory ‘Success-Test’: File exists
Creation Failed
/path/to/current/directory
...
```
