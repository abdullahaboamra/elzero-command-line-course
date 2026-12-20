# Command Line & Simple Bash Scripts

![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![Lessons](https://img.shields.io/badge/Lessons-27-blue)
![License](https://img.shields.io/badge/License-MIT-green)

Structured notes, command cheat sheets, and practice Bash scripts from the **Command Line** course on [Elzero Web School](https://elzero.org/courses/command-line).

## Course Overview

- **Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line) ([YouTube Playlist](https://www.youtube.com/playlist?list=PLPekubhUiZ90))
- **Scope:** 27 lessons across 5 sections
- **Key Skills:** File & directory management, text processing & pipes, terminal productivity, pattern matching, and Bash scripting basics.
- **Quick Reference:** [Full Command & Flag Cheat Sheet](./CHEATSHEET.md)

## Repository Structure

| Section | Lessons | Focus |
|---|---|---|
| [01 - Getting Started and Managing Files](./01-getting-started-and-managing-files/notes.md) | 1 – 8 | `pwd`, `cd`, `ls`, `mkdir`, `touch`, `cp`, `mv`, `rm`, `rmdir` ([Assignments](./01-getting-started-and-managing-files/assignments/README.md)) |
| [02 - Working With File Contents](./02-working-with-file-contents/notes.md) | 9 – 13 | `cat`, `head`, `tail`, `less`, `>`, `>>`, `grep`, `\|`, `sort`, `uniq`, `wc` ([Assignments](./02-working-with-file-contents/assignments/README.md)) |
| [03 - Working Efficiently in the Terminal](./03-working-efficiently-in-terminal/notes.md) | 14 – 18 | Listing flags, paths, keyboard shortcuts, `history`, `;`, `&&`, `\|\|` ([Assignments](./03-working-efficiently-in-terminal/assignments/README.md)) |
| [04 - Finding and Matching Files](./04-finding-and-matching-files/notes.md) | 19 – 22 | Wildcards (`*`, `?`, `[...]`), `find`, and `alias` ([Assignments](./04-finding-and-matching-files/assignments/README.md)) |
| [05 - Simple Bash Scripts](./05-simple-bash-scripts/notes.md) | 23 – 27 | Shebang, variables, `read`, `if/else`, positional arguments (`$1`, `$#`) ([Assignments](./05-simple-bash-scripts/assignments/README.md)) |

## Practice Bash Scripts

Located in [`05-simple-bash-scripts/scripts/`](./05-simple-bash-scripts/scripts/):

- [`01-basic-commands.sh`](./05-simple-bash-scripts/scripts/01-basic-commands.sh) — Executes basic commands, prints the working directory, and waits for user input.
- [`02-project-generator.sh`](./05-simple-bash-scripts/scripts/02-project-generator.sh) — Interactive script that validates input and scaffolds a frontend project (`index.html`, `css/style.css`, `js/main.js`, `imgs/`).
- [`03-script-arguments.sh`](./05-simple-bash-scripts/scripts/03-script-arguments.sh) — Demonstrates positional script arguments (`$1`–`$4`) and argument count (`$#`).
- [`04-backup.sh`](./05-simple-bash-scripts/scripts/04-backup.sh) — Creates a timestamped backup copy of any directory.
- [`05-log-analyzer.sh`](./05-simple-bash-scripts/scripts/05-log-analyzer.sh) — Summarizes lines, errors, warnings, and top repeated errors in a log file.

### Quick Start

> **Windows Note:** Run `.sh` scripts using **Git Bash** or **WSL** (Linux/macOS terminals work natively). You can also run any script directly with `bash script.sh` without needing `chmod +x`.

```bash
cd 05-simple-bash-scripts/scripts

# Run directly with bash (works on Git Bash / WSL / Linux / macOS)
bash 01-basic-commands.sh

# Or make scripts executable and run with ./
chmod +x *.sh
./01-basic-commands.sh
./02-project-generator.sh
./03-script-arguments.sh "Abdullah" "Command Line" "2h 42m" "Free"
./04-backup.sh ../../01-getting-started-and-managing-files
```

## License

This repository is licensed under the [MIT License](./LICENSE).
