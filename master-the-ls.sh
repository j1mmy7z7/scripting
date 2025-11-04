!#/bin/bash
ls -1tu --time=atime --classify | sed '/^\./d' | tr '\n' ',' | sed 's/,$/\n/'
