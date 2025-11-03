#!/bin/bash
find . -type f -name "*z" && find . -name "a*" ! \( -type f -name "*z" \)
