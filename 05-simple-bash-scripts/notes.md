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
- **Make executable:** `chmod +x script.sh` and run with `./script.sh`.
- **Variables:** `name="Elzero"` (no spaces around `=`), accessed with `"$name"`.
- **User Input:** `read -p "Prompt: " var_name`
- **Conditions:**
  ```bash
  if [ -z "$var" ]; then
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
