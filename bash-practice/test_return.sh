#!/bin/bash

# WRONG way for math: using "return" (only works for 0-255!)
add_wrong() {
    local total=$(($1+$2))
    return "$total"
}

add_wrong 100 200
echo "Using return gives: $?"

# RIGHT way for values: using "echo" + $(...)
add_right() {
    local total=$(($1+$2))

    echo "$total"
}

result=$(add_right 100 200)
echo "Using echo gives: $result"