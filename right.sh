#!/bin/bash
find . -iregex '.*\.\(txt\)' | rev | cut -d "." -f 2 | cut -d "/" -f 1 | rev > filtered_files.txt
