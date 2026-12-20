# Section 02: Working With File Contents

Covers **Lessons 9 – 13** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 9:** Read File Contents
- **Lesson 10:** Write to Files
- **Lesson 11:** Search Inside Files
- **Lesson 12:** Connect Commands With Pipes
- **Lesson 13:** Sort and Count Results

## Essential Commands

| Command | Stands For | Description | Example |
|---|---|---|---|
| `cat` | Con**cat**enate | Display or combine file contents | `cat notes.txt` |
| `head` | **Head** | Show first N lines (default 10) | `head -n 5 app.log` |
| `tail` | **Tail** | Show last N lines (default 10) | `tail -n 20 app.log` |
| `less` | **Less** (pager) | View file content page by page | `less large-file.txt` |
| `echo` | **Echo** | Print text or write to files | `echo "Hello" > file.txt` |
| `>` | Redirect (Overwrite) | Redirect output to a file (overwrites) | `ls > files.txt` |
| `>>` | Redirect (Append) | Redirect output to a file (appends) | `echo "Line 2" >> file.txt` |
| `grep` | **G**lobal **R**egular **E**xpression **P**rint | Search for patterns inside files | `grep -i "error" app.log` |
| `\|` | Pipe | Pass output of one command as input to another | `cat log.txt \| grep "404"` |
| `sort` | **Sort** | Sort lines of text | `sort names.txt` |
| `uniq` | **Uniq**ue | Filter adjacent duplicate lines | `sort names.txt \| uniq -c` |
| `wc` | **W**ord **C**ount | Count lines, words, and characters | `wc -l notes.txt` |

## Common Flags (Options)

| Flag | Stands For | Used With | Meaning |
|---|---|---|---|
| `-n` | **N**umber | `head -n 2`, `tail -n 2` | Number of lines to display |
| `-i` | **I**gnore case | `grep -i` | Case-insensitive search |
| `-c` | **C**ount / **C**haracters | `uniq -c`, `wc -c` | Count occurrences (`uniq`) or bytes/characters (`wc`) |
| `-l` | **L**ines | `wc -l` | Count number of lines |
| `-w` | **W**ords | `wc -w` | Count number of words |

## Assignments
- [Section 02 Assignments (Lessons 9 – 13)](./assignments/README.md) — 5 hands-on tasks covering file writing, viewing, searching, sorting, and pipes.
