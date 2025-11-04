#!/bin/bash
find . -iregex '.*\.\(txt\)' | cut -d "/" -f 3 | cut -d "." -f 1
