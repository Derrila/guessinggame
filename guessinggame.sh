#!/usr/bin/env bash
# guessinggame.sh - guess how many files are in the current directory

# Function: count the regular (non-hidden) files in the current directory
count_files() {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l | tr -d ' '
}

# Function: read a guess, re-prompting until it is a valid whole number
get_guess() {
    local input
    while true; do
        read -r input
        if [[ "$input" =~ ^[0-9]+$ ]]; then
            echo "$input"
            return
        fi
        echo "Please enter a whole number (0 or more):" >&2
    done
}

actual=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"
echo "Type in your guess and press Enter:"

guess=$(get_guess)

while [[ $guess -ne $actual ]]; do
    if [[ $guess -lt $actual ]]; then
        echo "Your guess is too low. Try again:"
    else
        echo "Your guess is too high. Try again:"
    fi
    guess=$(get_guess)
done

echo "Congratulations! You guessed correctly."
echo "There are $actual files in the current directory."
