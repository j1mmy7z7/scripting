#!/usr/bin/env  bash

ls -l | sed -n '1d;1p;2~2p'
