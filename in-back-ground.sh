#!/bin/bash
# nohup sh -c  'cat facts | grep "moon" && > /dev/tty &&  echo "The moon fact was found!" >> output.txt' &
nohup sh -c '
    if matching_lines=$(cat facts | grep "moon"); then
        echo "$matching_lines" > /dev/tty
        echo "The moon fact was found!" >> output.txt
    fi
' &
