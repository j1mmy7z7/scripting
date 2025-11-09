#!/usr/bin/env bash

number_regex='^[+-]?[0-9]+([.][0-9]+)?$'
# int_regex='^[0-9]+$'

if [[ $# -ne 1 ]]; then
  >&2 echo "Error: expect 1 argument only!"
  exit 1
fi

count=$1
declare -a results
for ((i=1; i <= count; i++)); do
  read -p "Student Name #$i: " name
  read -p "Student Grade #$i: " grade

  if [[ ! $grade =~ $number_regex || $grade -gt 100 || $grade -lt 0 ]]; then
    >&2 echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted."
    exit 1
  fi

  result=""
  if [[ $grade -ge 90 ]]; then
    result="$name: You did an excellent job!"
  elif [[ $grade -ge 70 ]]; then
    result="$name: You did a good job!"
  elif [[ $grade -ge 50 ]]; then
    result="$name: You need a bit more effort!"
  else
    result="$name: You had a poor performance!"
  fi

  results+=("$result")
done

for student in "${results[@]}";
do
  echo "$student"
done
