#!/usr/bin/env bash

# Guess the number of regular files in this directory.
function count_files {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid nonnegative integer."
        continue
    fi

    if (( 10#$guess < correct ))
    then
        echo "Your guess is too low!"
    elif (( 10#$guess > correct ))
    then
        echo "Your guess is too high!"
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done

echo "Thanks for playing!"
