#!/usr/bin/env bash

array=("red" "blue" "green" "white" "black")

if [[ "$#" -ne 1 ]]; then
  echo "Error"
elif ! [[ $1 =~ ^[0-9]+$ ]]; then
  echo "Error"
elif [[ $1 -lt 0 || $1 -ge ${#array[@]} ]]; then
  echo "Error"
else
  echo ${array[$1]}
fi
