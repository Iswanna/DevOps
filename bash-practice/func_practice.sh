#!/bin/bash

# This function take two arguments when called. 
# This functions then creates the file name passed as the first argument. 
# The function then adds execution permission to the file created if the second argument is true.
create_file() {
    local file_name="$1"
    local is_script="$2"

    touch "$file_name"
    echo "Created $file_name"

    if [ "$is_script" = "true" ]
    then
        chmod u+x "$file_name"
        echo "Added execution permission to $file_name"
    fi

    rm "$file_name"

}

create_file "note.txt" "true"
create_file "config.yaml" "false"
create_file "my_script.sh" "true"