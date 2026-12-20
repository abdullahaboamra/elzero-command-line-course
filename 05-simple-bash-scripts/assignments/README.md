# Section 05: Assignments — Simple Bash Scripts

**Lessons:** 23 – 27  
**Source:** [Elzero Academy — Command Line](https://elzero.org/courses/command-line)

---

## Assignment 01 — First Script (`welcome.sh`) (أول سكريبت)

**Requirements:**
- Create a file named `welcome.sh`.
- When executed, it should:
  - Print `Welcome To My Script`
  - Display the current working directory (`pwd`)
  - List files and directories (`ls`)
  - Print `Script Finished`

**Solution ([`welcome.sh`](./welcome.sh)):**
```bash
#!/bin/bash

echo "Welcome To My Script"
pwd
ls
echo "Script Finished"
```

**Run:**
```bash
bash welcome.sh
```

---

## Assignment 02 — Variables and User Input (`profile.sh`) (المتغيرات وإدخال البيانات)

**Requirements:**
- Create a file named `profile.sh`.
- Store the course name `Command Line` inside a variable.
- Prompt the user for their name and store it in another variable.
- Print a welcome message with the name and print the course name from the variable.

**Solution ([`profile.sh`](./profile.sh)):**
```bash
#!/bin/bash

course="Command Line"
read -p "Enter your name: " name   # -p = Prompt message

echo "Hello $name"
echo "You Are Learning $course"
```

**Run & Expected Output (if user enters `Osama`):**
```text
$ bash profile.sh
Enter your name: Osama
Hello Osama
You Are Learning Command Line
```

---

## Assignment 03 — Receiving Arguments (`student.sh`) (استقبال Arguments)

**Requirements:**
- Create a file named `student.sh`.
- Receive the student name as the 1st argument.
- Receive the course name as the 2nd argument.
- Print both values and print the number of arguments passed.

**Solution ([`student.sh`](./student.sh)):**
```bash
#!/bin/bash

echo "Student: $1"
echo "Course: $2"
echo "Arguments Count: $#"
```

**Run & Expected Output:**
```text
$ bash student.sh "Osama Elzero" "Command Line"
Student: Osama Elzero
Course: Command Line
Arguments Count: 2
```

---

## Assignment 04 — Validating Project Name (`project.sh`) (التحقق من اسم المشروع)

**Requirements:**
- Create a file named `project.sh`.
- Receive the project name as the 1st argument.
- If the name is missing or empty, print a usage message.
- Otherwise, create the project directory, create `index.html` inside it, and print a confirmation message containing the project name.

**Solution ([`project.sh`](./project.sh)):**
```bash
#!/bin/bash

project_name="$1"

if [ -z "$project_name" ]; then     # -z = Zero length (empty string)
    echo "Usage: bash $0 <project-name>"
    exit 1
else
    mkdir "$project_name"
    touch "$project_name/index.html"
    echo "Project '$project_name' created successfully!"
fi
```

**Run & Expected Output:**
```text
$ bash project.sh
Usage: bash project.sh <project-name>

$ bash project.sh my-app
Project 'my-app' created successfully!
```
