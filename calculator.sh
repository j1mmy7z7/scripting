#!/usr/bin/env bash
number_regex='^[-+]?[0-9]*\.?[0-9]+$'
zero_regex='^[-+]?0*\.?0*$'

if [[ $# -ne 3 ]]; then
  >&2 echo "Error: expect 3 arguments"
  exit 1
elif [[ ! $1 =~ $number_regex || ! $3 =~ $number_regex ]]; then
  >&2 echo "Error: invalid number"
  exit 4
elif [[ $2 == "/" && $3 =~ $zero_regex ]]; then
  >&2 echo "Error: division by 0"
  exit 2
fi

do_add () {
  local result=$(echo "$1 + $2" | bc | tr -d '\n'| sed 's/\\/\\ /g')
  printf "%s\n" "$result"
}
do_sub() {
  local result=$(echo "$1 - $2" | bc | tr -d '\n'| sed 's/\\/\\ /g')
  printf "%s\n" "$result"
 }
do_mult() {
  local result=$(echo "$1 * $2" | bc | tr -d '\n'| sed 's/\\/\\ /g')
  printf "%s\n" "$result"
}
do_divide() {
  local result=$(echo "$1 / $2" | bc | tr -d '\n'| sed 's/\\/\\ /g')
  printf "%s\n" "$result"
}

case $2 in
  "+")
    do_add "$1" "$3"
    ;;
  "-")
    do_sub "$1" "$3"
    ;;
  "*")
    do_mult "$1" "$3"
    ;;
  "/")
    do_divide "$1" "$3"
    ;;
  *)
    >&2 echo "Error: invalid operator"
    exit 3
    ;;
esac 


