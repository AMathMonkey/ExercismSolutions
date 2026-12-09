#!/usr/bin/env bash

if (( $1 < 1 )); then
    echo 'Error: Only positive numbers are allowed'
    exit 1
fi

(( n = $1 ))
for (( res = 0; n > 1; ++res )); do
    if (( n % 2 == 0 )); then
        (( n /= 2 ))
    else
        (( n = n * 3 + 1 ))
    fi
done

printf '%d\n' "$res"
