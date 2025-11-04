#!/bin/bash
printenv | grep "H" | awk -F "=" '{print $1}' 
