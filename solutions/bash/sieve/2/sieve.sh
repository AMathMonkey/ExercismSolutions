#!/usr/bin/env bash

max=$1
is_prime=()
result=()
for (( i = 0; i <= max; ++i )); do
    is_prime+=(1)
done

for (( i = 2; i <= max; ++i )); do
    (( is_prime[i] )) || continue
    result+=("$i")
    for (( j = i * 2; j <= max; j += i )); do
        (( is_prime[j] = 0 ))
    done
done

echo "${result[@]}"