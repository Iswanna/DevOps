#!/bin/bash

created_count=0
setup_project() {
    local folder_name="$1"

    if [ -d "$folder_name" ]
    then
        echo "$folder_name already exist"
        return 1
    else
        mkdir "$folder_name"
        echo "#!/bin/bash" > "$folder_name"/run.sh
        echo "echo \"A shebang inside run.sh\"" >> "$folder_name"/run.sh
        chmod u+x "$folder_name/run.sh"
        return 0

    fi

}

if [ "$#" -eq 0 ]
then
    read -p "Enter a folder name: " folder_name
    if setup_project "$folder_name"
    then
        created_count=$(($created_count+1))
    fi
else
    for folder_name in "$@"
    do
        if setup_project "$folder_name"
        then    
            created_count=$(($created_count+1))
        fi
    done

fi


echo "$created_count"