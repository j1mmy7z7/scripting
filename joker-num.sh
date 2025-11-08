#!/usr/bin/env bash

if [[ $# -ne 1 ]]; then
  echo "Error: wrong argument"
  exit 1
fi

number_regex='^[-+]?[0-9]+$'
result=$1


if ! [[ $result =~ $number_regex ]] || [[ $result -lt 1 || $result -gt 100 ]]; then
  echo "Error: wrong argument"
  exit 1
fi

count=5
moves=0

for ((;;)); do
  if [[ $count -eq 0 ]]; then
    echo "You lost, the number was $result"
    break
  fi

  echo "Enter your guess ($count tries left):"
  read guess

  if ! [[ $guess =~ $number_regex ]]; then
    continue
  elif [[ $guess -lt 1 || $guess -gt 100 ]]; then
    continue
    exit 1
  fi

  ((count--))
  ((moves++))

  if [[ $guess -gt $result ]]; then
    echo "Go down"
  elif [[ $guess -lt $result ]]; then
    echo "Go up"
  else
    echo "Congratulations, you found the number in $moves moves!"
    break
  fi
done
