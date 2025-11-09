#!/usr/bin/env bash

if [[ $# -ne 2 ]]; then
 >&2 echo "Error: expect 2 arguments"
 exit 1
fi

result=""

case $1 in
  "-e")
    result="$(getent passwd "$2")"
    if [[ -z $result  ]]; then
      echo "no"
    else
      echo "yes"
    fi
  ;;
  "-i")
    result="$(getent passwd "$2")"
    if [[ -n $result ]]; then
      echo "$result"  
    fi
  ;;
  *)
    >&2 echo "Error: unknown flag"
    exit 1
  ;;
esac
