#!/bin/bash
find . -type f ! -iname "*.txt" | rev | cut -d "/" -f 1 | rev | cut -d "." -f 1 > filtered_files.txt 
