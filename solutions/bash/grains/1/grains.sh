#!/usr/bin/env bash

grains() {
    echo "2 ^ ($1 - 1)" | bc
}

if [[ $1 == total ]]; then
    ((res = 0))
    for ((i = 1; i <= 64; ++i)); do
        res=$(echo "$res + $(grains "$i")" | bc)
    done
    echo "$res"
elif (($1 >= 1 && $1 <= 64)); then
    echo "$(grains "$1")"
else
    echo 'Error: invalid input'
    exit 1
fi
