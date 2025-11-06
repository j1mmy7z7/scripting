#!/bin/bash
(ls -R | grep '\.txt'; touch new && chmod 755 new && echo Search complete > new) &
jobs
