#!/usr/bin/env bash
array=("red" "blue" "green" "white" "black")

if [[ "$#" -ne 1 ]]; then
  echo "Error"
  exit 1
fi

if ! [[ $1 =~ ^[0-9]+$ ]]; then
  echo "Error"
  exit 1
fi

index=$(( $1 - 1 ))

if [[ $index -lt 0 || $index -ge ${#array[@]} ]]; then
  echo "Error"
  echo "the number passed is $1"
else
  echo ${array[$index]}
fi
