#!/bin/bash
# Lessons 24-25: Variables, User Input, and If/Else Conditions
# Interactive script that scaffolds a basic frontend project structure.

read -p "Enter your Project Name: " project

if [ -z "$project" ]; then
    echo "Project name cannot be empty."
else
    read -p "Create project '$project'? (yes/no): " answer

    if [ "$answer" = "yes" ]; then
        mkdir -p "$project/css" "$project/js" "$project/imgs"
        touch "$project/index.html" "$project/css/style.css" "$project/js/main.js"
        echo "$project project is ready!"
    else
        echo "Creation cancelled."
    fi
fi
