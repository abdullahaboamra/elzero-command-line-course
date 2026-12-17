#!/bin/bash
# Lesson 26: Script Arguments
# Demonstrates passing positional arguments ($1, $2, $3, $4) and counting them ($#).
# Usage: ./03-script-arguments.sh <name> <course> <time> <price>

name="$1"
course="$2"
time="$3"
price="$4"

echo "Hello $name"
echo "How are you doing, $name?"
echo "I am happy to see you, $name."
echo "You have $course course"
echo "Time is: $time"
echo "You should pay: $price"
echo "Number of arguments: $#"
