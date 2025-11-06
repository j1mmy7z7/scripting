#!/bin/bash
touch show-info.sh
chmod 775 show-info.sh

cat -e << EOF > show-info.sh
echo The current directory is: $PWD
echo The default paths are: $PATH
echo The current user is: $USERNAME
EOF
