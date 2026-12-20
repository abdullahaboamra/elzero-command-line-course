# Command Line & Bash Cheat Sheet

A complete quick-reference guide covering all **27 lessons** from Elzero Web School's **Command Line** course, including what every command and `-flag` stands for.

---

## 1. Navigation & File Management

| Command | Stands For | Description | Example |
|---|---|---|---|
| `pwd` | **P**rint **W**orking **D**irectory | Show current directory path | `pwd` |
| `ls` | **L**i**s**t | List directory contents | `ls -la` |
| `cd` | **C**hange **D**irectory | Move to another directory | `cd docs/`, `cd ..`, `cd ~` |
| `clear` | **Clear** | Clear terminal screen (`Ctrl + L`) | `clear` |
| `mkdir` | **M**a**k**e **Dir**ectory | Create directories | `mkdir -p app/css app/js` |
| `touch` | **Touch** | Create empty files | `touch index.html style.css` |
| `cp` | **C**o**p**y | Copy files or directories | `cp a.txt b.txt`, `cp -r src/ dist/` |
| `mv` | **M**o**v**e | Move or rename files/directories | `mv old.txt new.txt` |
| `rm` | **R**e**m**ove | Delete files or directories | `rm file.txt`, `rm -rf temp/` |
| `rmdir` | **R**e**m**ove **Dir**ectory | Delete empty directories only | `rmdir empty-dir` |

### Common Flags
- `-l` (**L**ong) — Detailed listing (permissions, owner, size, date)
- `-a` (**A**ll) — Include hidden files (starting with `.`)
- `-h` (**H**uman-readable) — Show sizes in KB/MB/GB (`ls -lh`)
- `-p` (**P**arents) — Create parent directories if missing (`mkdir -p`)
- `-r` (**R**ecursive) — Include subdirectories and their contents (`cp -r`, `rm -r`)
- `-f` (**F**orce) — Delete without prompting (`rm -f`)

---

## 2. Working With File Contents

| Command | Stands For | Description | Example |
|---|---|---|---|
| `cat` | Con**cat**enate | Print full file contents | `cat courses.txt` |
| `head` | **Head** | Show first N lines (default 10) | `head -n 2 courses.txt` |
| `tail` | **Tail** | Show last N lines (default 10) | `tail -n 2 courses.txt` |
| `less` | **Less** (pager) | Scroll through large files | `less app.log` |
| `echo` | **Echo** | Print text or write to files | `echo "Hi" > file.txt` |
| `grep` | **G**lobal **R**egular **E**xpression **P**rint | Search text patterns in files | `grep -i "error" app.log` |
| `sort` | **Sort** | Sort lines alphabetically | `sort names.txt` |
| `uniq` | **Uniq**ue | Filter adjacent duplicate lines | `sort names.txt \| uniq -c` |
| `wc` | **W**ord **C**ount | Count lines, words, or bytes | `wc -l courses.txt` |

### Redirection, Pipes & Flags
- `>` — Redirect output and **overwrite** target file
- `>>` — Redirect output and **append** to target file
- `|` (Pipe) — Pass output of left command as input to right command
- `-n` (**N**umber) — Number of lines (`head -n 5`, `tail -n 5`)
- `-i` (**I**gnore case) — Case-insensitive search (`grep -i`)
- `-c` (**C**ount / **C**haracters) — Count duplicates (`uniq -c`) or bytes (`wc -c`)
- `-l` (**L**ines) — Line count (`wc -l`)
- `-w` (**W**ords) — Word count (`wc -w`)

---

## 3. Terminal Productivity & Shortcuts

### Keyboard Shortcuts
| Shortcut | Action |
|---|---|
| `Tab` | Autocomplete commands, files, and folder names |
| `↑` / `↓` | Navigate previous / next commands in history |
| `Ctrl + A` / `Ctrl + E` | Jump to start / end of the command line |
| `Ctrl + U` | Clear the current line before the cursor |
| `Ctrl + L` | Clear the terminal screen |
| `Ctrl + C` | Cancel the running command or clear current prompt |
| `Ctrl + R` | Reverse-search command history |

### History & Command Chaining
- `history` — List executed commands (`history | grep "mkdir"`)
- `!!` — Re-run the last command
- `!n` — Re-run command number `n` from history
- `cmd1 ; cmd2` — Run `cmd2` regardless of whether `cmd1` succeeded
- `cmd1 && cmd2` — Run `cmd2` **only if** `cmd1` succeeded
- `cmd1 || cmd2` — Run `cmd2` **only if** `cmd1` failed

---

## 4. Finding & Matching Files

### Wildcards
| Pattern | Meaning | Example |
|---|---|---|
| `*` | Zero or more characters | `ls *.html`, `ls note*` |
| `?` | Exactly one character | `ls note?.txt` |
| `[abc]` | Any single character in brackets | `ls [ac].txt` |
| `[a-z]` | Any single character in range | `ls [a-c].txt` |
| `[!abc]` | Any character **not** in brackets | `ls [!b].txt` |

### `find` & `alias`
```bash
find . -name "guide.txt"        # -name = Name pattern
find . -type d -name "docs"     # -type d = Directory, -type f = File
alias showall='ls -la'          # Create session shortcut
unalias showall                 # Remove shortcut
```

---

## 5. Simple Bash Scripts

```bash
#!/bin/bash

# Variables (no spaces around '=')
course="Command Line"

# User input (-p = Prompt)
read -p "Enter your name: " name

# Condition (-z = Zero length / empty string)
if [ -z "$name" ]; then
    echo "Name cannot be empty."
    exit 1
fi

echo "Hello $name, welcome to $course!"
echo "Script: $0 | First Arg: $1 | Total Args: $#"
```

- Make executable: `chmod +x script.sh` (`chmod` = **Ch**ange **Mod**e, `+x` = add e**x**ecute permission) and run with `./script.sh`
- Or run directly without `chmod`: `bash script.sh` (works cleanly on Windows Git Bash / WSL / Linux / macOS)

### Creating & Editing Files From Terminal
- **Using `nano` (Terminal Editor):**
  ```bash
  nano script.sh
  ```
  - Write your code, then press `Ctrl + O` + `Enter` to **save** (**O**utput), and `Ctrl + X` to **exit**.
- **Using VS Code (`code`):**
  ```bash
  code script.sh        # Open (or create) file in VS Code
  code .                # Open current folder in VS Code
  ```
- **Using `cat` with Here Document (`EOF`):**
  ```bash
  cat > script.sh << "EOF"
  #!/bin/bash
  echo "Hello World"
  EOF
  ```
  - Type your lines, press `Enter`, then type `EOF` on a new line to finish and save.
