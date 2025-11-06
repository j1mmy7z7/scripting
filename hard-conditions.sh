#!/bin/bash
test -e "$1" && test -x "$1" && echo "File is executable" || echo "File is not an executable or does not exist"
