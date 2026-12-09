#!/usr/bin/env bash

input=${1,,}
for letter in {a..z}; do
    [[ $input == *"$letter"* ]] || { echo 'false'; exit; }
done

echo 'true'
