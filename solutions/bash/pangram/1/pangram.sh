#!/usr/bin/env bash

alpha='abcdefghijklmnopqrstuvwxyz'
input=${1,,}
for (( i = 0; i < ${#alpha}; ++i )); do
    [[ $input == *"${alpha:$i:1}"* ]] || { echo 'false'; exit; }
done

echo 'true'
