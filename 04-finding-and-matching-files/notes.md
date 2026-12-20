# Section 04: Finding and Matching Files

Covers **Lessons 19 – 22** from Elzero Web School's Command Line course.

## Topics Covered
- **Lesson 19:** Wildcards Basics
- **Lesson 20:** Match Specific Characters
- **Lesson 21:** Find Files and Directories
- **Lesson 22:** Create Command Aliases

## Wildcards & Pattern Matching

| Pattern | Meaning | Example |
|---|---|---|
| `*` | Matches zero or more characters | `ls *.txt` |
| `?` | Matches any single character | `ls file?.txt` |
| `[abc]` | Matches any single character inside brackets | `ls file[123].txt` |
| `[a-z]` | Matches any single character in range | `ls file[A-C].txt` |
| `[!abc]` | Matches any character NOT in brackets | `ls file[!1].txt` |

## Finding Files & Aliases

- `find <path> -name "<pattern>"` — **Find** files by name (`-name` = **Name** pattern)
  - `-type d` — **Type** **D**irectory (`d` = Directory, `f` = File)
  ```bash
  find . -name "*.js"
  find . -type d -name "css"
  ```
- `alias name='command'` — Create a shortcut (**Alias**) for a long command
  ```bash
  alias ll='ls -la'   # -l = Long, -a = All
  alias gs='git status'
  ```
- `unalias name` — Remove (**Unalias**) an existing alias
- Persist aliases by adding them to `~/.bashrc` or `~/.bash_profile`.

## Assignments
- [Section 04 Assignments (Lessons 19 – 22)](./assignments/README.md) — 5 hands-on tasks covering wildcards (`*`, `?`, `[...]`), `find`, and `alias`.
