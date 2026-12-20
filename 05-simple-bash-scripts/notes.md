# Section 05: Simple Bash Scripts

Covers **Lessons 23 – 27** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 23:** Your First Bash Script
- **Lesson 24:** Variables and User Input
- **Lesson 25:** Conditions With If And Else
- **Lesson 26:** Script Arguments
- **Lesson 27:** The End And Some Tips

## Key Concepts

- **Shebang:** `#!/bin/bash` at the top of the file tells the system which interpreter to use.
- **Create / Edit a script:**
  - `nano script.sh` — Edit in terminal (`Ctrl + O` + `Enter` to save, `Ctrl + X` to exit).
  - `code script.sh` — Open/create file in VS Code.
  - `cat > script.sh << "EOF"` — Write multi-line content directly in terminal, then type `EOF` on a new line to finish.
- **Run a script:**
  - `bash script.sh` — Run directly with `bash` (works on Windows Git Bash / WSL without `chmod +x`).
  - `chmod +x script.sh` (`chmod` = **Ch**ange **Mod**e, `+x` = add e**x**ecute permission), then `./script.sh`.
- **Variables:** `name="Elzero"` (no spaces around `=`), accessed with `"$name"`.
- **User Input:** `read -p "Prompt: " var_name` (`-p` = **P**rompt message before reading input)
- **Conditions:**
  ```bash
  if [ -z "$var" ]; then       # -z = Zero length (checks if string is empty)
      echo "Empty"
  elif [ "$var" = "yes" ]; then
      echo "Confirmed"
  else
      echo "Other"
  fi
  ```
- **Script Arguments:** `$1`, `$2`, ... for positional arguments, `$#` for argument count, `$0` for script name.

## Practice Scripts
- [01-basic-commands.sh](./scripts/01-basic-commands.sh) — Basic commands, `pwd`, and `read` pause.
- [02-project-generator.sh](./scripts/02-project-generator.sh) — Interactive frontend project folder/file generator using `read` and `if/else`.
- [03-script-arguments.sh](./scripts/03-script-arguments.sh) — Using positional arguments (`$1`–`$4`) and `$#`.
- [04-backup.sh](./scripts/04-backup.sh) — Timestamped directory backup using `cp -r`, `mkdir -p`, and `date`.
- [05-log-analyzer.sh](./scripts/05-log-analyzer.sh) — Log summary using `grep`, `sort`, `uniq -c`, and `wc -l`.

## Assignments
- [Section 05 Assignments (Lessons 23 – 27)](./assignments/README.md) — 4 hands-on Bash scripting tasks (`welcome.sh`, `profile.sh`, `student.sh`, `project.sh`).
