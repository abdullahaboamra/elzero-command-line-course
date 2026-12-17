# Section 02: Working With File Contents

Covers **Lessons 9 – 13** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 9:** Read File Contents
- **Lesson 10:** Write to Files
- **Lesson 11:** Search Inside Files
- **Lesson 12:** Connect Commands With Pipes
- **Lesson 13:** Sort and Count Results

## Essential Commands

| Command | Description | Example |
|---|---|---|
| `cat` | Display file contents | `cat notes.txt` |
| `head` | Show first N lines (default 10) | `head -n 5 app.log` |
| `tail` | Show last N lines (default 10) | `tail -n 20 app.log` |
| `less` | View file content page by page | `less large-file.txt` |
| `echo` | Print text or write to files | `echo "Hello" > file.txt` |
| `>` | Redirect output (overwrite file) | `ls > files.txt` |
| `>>` | Redirect output (append to file) | `echo "Line 2" >> file.txt` |
| `grep` | Search for patterns inside files | `grep -i "error" app.log` |
| `\|` (Pipe) | Pass output of one command as input to another | `cat log.txt \| grep "404"` |
| `sort` | Sort lines of text | `sort names.txt` |
| `uniq` | Filter adjacent duplicate lines | `sort names.txt \| uniq -c` |
| `wc` | Count lines (`-l`), words (`-w`), characters (`-c`) | `wc -l notes.txt` |
