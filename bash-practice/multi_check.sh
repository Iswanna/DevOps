#!/bin/bash

if [ $# -eq 0 ]
then
    echo "Usage: ./multi_check.sh <file or folder name>"
    exit 1
fi

for item in "$@"
do 
    if [ -d "$item" ]
    then
        echo "$item is a directory"
    elif [ -f "$item" ]
    then
        echo "$item is a standard file"
    else 
        echo "$item does not exist"
    fi
done
