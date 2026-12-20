# Section 01: Getting Started and Managing Files

Covers **Lessons 1 – 8** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 1:** Introduction About The Course
- **Lesson 2:** Command Line, Terminal, and Shell
- **Lesson 3:** Set Up Your Environment
- **Lesson 4:** Your First Commands
- **Lesson 5:** Navigate Files and Directories
- **Lesson 6:** Create Files and Directories
- **Lesson 7:** Copy, Move, and Rename
- **Lesson 8:** Delete Files and Directories

## Essential Commands

| Command | Stands For | Description | Example |
|---|---|---|---|
| `pwd` | **P**rint **W**orking **D**irectory | Print current directory path | `pwd` |
| `ls` | **L**i**s**t | List directory contents | `ls -la` |
| `cd` | **C**hange **D**irectory | Change directory | `cd projects/`, `cd ..`, `cd ~` |
| `clear` | **Clear** | Clear terminal screen | `clear` |
| `mkdir` | **M**a**k**e **Dir**ectory | Create directories | `mkdir -p app/css app/js` |
| `touch` | **Touch** | Create empty files (or update timestamp) | `touch index.html style.css` |
| `cp` | **C**o**p**y | Copy files or directories | `cp file.txt backup/`, `cp -r src/ dist/` |
| `mv` | **M**o**v**e | Move or rename files/directories | `mv old.txt new.txt`, `mv file.txt docs/` |
| `rm` | **R**e**m**ove | Remove files or directories | `rm file.txt`, `rm -rf temp/` |
| `rmdir` | **R**e**m**ove **Dir**ectory | Remove empty directories | `rmdir empty-folder` |

## Common Flags (Options)

| Flag | Stands For | Used With | Meaning |
|---|---|---|---|
| `-l` | **L**ong | `ls -l` | Long listing format (permissions, owner, size, date) |
| `-a` | **A**ll | `ls -a` | Show all files, including hidden files (starting with `.`) |
| `-p` | **P**arents | `mkdir -p` | Create parent directories as needed without error |
| `-r` | **R**ecursive | `cp -r`, `rm -r` | Process directories and their contents recursively |
| `-f` | **F**orce | `rm -f` | Force removal without confirmation prompts |

## Assignments
- [Section 01 Assignments (Lessons 1 – 8)](./assignments/README.md) — 6 hands-on tasks covering navigation, creating, copying, moving, renaming, and deleting files and directories.
