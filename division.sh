#!/usr/bin/env bash
number_regex='^[-+]?[0-9]*\.?[0-9]+$'
zero_regex='^[-+]?0*\.?0*$'
if [[ "$#" -ne 2 ]]; then
    echo "Error: two numbers must be provided"
elif ! [[ "$1" =~ $number_regex && "$2" =~ $number_regex ]]; then
    echo "Error: both arguments must be numeric"
elif [[ $2 =~ $zero_regex ]]; then
    echo "Error: division by zero is not allowed"
else
    result=$(echo "$1 / $2" | bc | tr -d '\n')
    # If result longer than 70 chars, insert "\ " at position 70 without newline
    if [[ ${#result} -gt 70 ]]; then
        echo "the first is $1"
        echo "the second is $2"
        printf "%s %s\n" "${result:0:70}" "${result:70}"
    else
        printf "%s\n" "$result"
    fi
fi

