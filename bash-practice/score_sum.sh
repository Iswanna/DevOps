#!/bin/bash

sum=0

while true
do
    read -p "Enter a score (or q to quit): " score

    if [ "$score" = "q" ]
    then
        echo "Goodbye"
        echo "Total sum is $sum"
        break
    fi

    sum=$(($sum+$score))
done