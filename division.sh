#!/usr/bin/env bash
number_regex='^[-+]?[0-9]*\.?[0-9]+$'
zero_regex='^[-+]?0*\.?0*$'
if [[ "$#" -ne 2 ]]; then
    echo "Error: two numbers must be provided"
elif ! [[ "$1" =~ $number_regex && "$2" =~ $number_regex ]]; then
    echo "Error: both arguments must be integers"
elif [[ $2 =~ $zero_regex ]]; then
    echo "Error: division by zero is not allowed"
else
    echo "$1 / $2" | bc
fi
