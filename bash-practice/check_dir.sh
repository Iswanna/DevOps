#!/bin/bash

target_dir="$1"

if [ $# -eq 0 ]
then
    echo "Usage: ./check_dir.sh <folder_name>"
    exit 1

fi

if [ -d "$target_dir" ]
then
    echo "$target_dir folder exist. Contents: "
    touch "$target_dir"/test.txt
    ls "$target_dir"
else
    echo "Not found. Creating it..."
    mkdir "$target_dir"
fi

