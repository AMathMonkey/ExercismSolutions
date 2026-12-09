#!/usr/bin/env bash

res=()
n=$1
while ((n > 1)); do
    for ((i = 2; 1; ++i)); do
        if ((n % i == 0)); then
            res+=("$i")
            ((n /= i))
            break
        fi
    done
done

echo "${res[@]}"
