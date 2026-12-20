#!/bin/bash
# Assignment 04: Validating Project Name

project_name="$1"

if [ -z "$project_name" ]; then
    echo "Usage: bash $0 <project-name>"
    exit 1
else
    mkdir "$project_name"
    touch "$project_name/index.html"
    echo "Project '$project_name' created successfully!"
fi
