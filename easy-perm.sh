#!/usr/bin/env bash

filepath_1=$(readlink -f exmaple2.txt)
chmod 746 $filepath_1 
filepath_2=$(readlink -f exmple.txt) 
chmod 644 $filepath_2
