# Section 03: Working Efficiently in the Terminal

Covers **Lessons 14 – 18** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 14:** List Files and Directories
- **Lesson 15:** Work With Files From Any Location
- **Lesson 16:** Keyboard Shortcuts and Autocomplete
- **Lesson 17:** Command History
- **Lesson 18:** Run Multiple Commands

## Essential Shortcuts & Commands

### Listing & Paths
- `ls` (**L**i**s**t) — List directory contents:
  - `-l` (**L**ong) — Long format (permissions, owner, size, date)
  - `-a` (**A**ll) — Show all files including hidden files (starting with `.`)
  - `-h` (**H**uman-readable) — Show sizes in KB, MB, GB (used with `-l`, e.g. `ls -lh`)
  - `-la` — Combined `-l` (**L**ong) + `-a` (**A**ll)
- **Absolute Path:** Starts from root (e.g., `/c/Users/name/project`)
- **Relative Path:** Relative to current directory (e.g., `./src`, `../assets`)

### Keyboard Shortcuts
| Shortcut | Action |
|---|---|
| `Tab` | Autocomplete file/directory names and commands |
| `Ctrl + C` | Cancel/interrupt the running command |
| `Ctrl + L` | Clear the terminal screen |
| `Ctrl + A` / `Ctrl + E` | Move cursor to start / end of line |
| `Ctrl + R` | Search command history interactively |

### History & Chaining Commands
- `history` — Display previously executed commands
- `!n` — Re-run command number `n` from history
- `!!` — Re-run the last command
- `cmd1 ; cmd2` — Always run `cmd2` after `cmd1`
- `cmd1 && cmd2` — Run `cmd2` only if `cmd1` succeeds
- `cmd1 || cmd2` — Run `cmd2` only if `cmd1` fails

## Assignments
- [Section 03 Assignments (Lessons 14 – 18)](./assignments/README.md) — 5 hands-on tasks covering hidden files, paths with spaces, shortcuts, command history, and command chaining.
