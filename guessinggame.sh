#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
  echo $(ls -1 | wc -l)
}

file_count=$(get_file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
  read -p "Enter your guess: " guess

  if [[ $guess -eq $file_count ]]
  then
    echo "🎉 Congratulations! You guessed it right."
    break
  elif [[ $guess -lt $file_count ]]
  then
    echo "Your guess is too low. Try again."
  else
    echo "Your guess is too high. Try again."
  fi
done
