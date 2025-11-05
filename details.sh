#!/bin/bash
chmod 600 file.txt
truncate -s 1000 file.txt
touch -a -m -d "2022-01-01 00:00:00" file.txt
