#!/usr/bin/env bash

array=("red" "blue" "green" "white" "black")

number_regex='^[-+]?[0-9]*\.?[0-9]+$'
if [[ "$#" -ne 1 ]]; then
  echo "Error"
elif ! [[ $1 =~ $number_regex ]]; then
  echo "Error"
elif [[ $1 -lt 0 || $1 -ge ${#array[@]} ]]; then
  echo "Error"
else
  echo "the number is $1"
  echo ${array[$1]}
fi
