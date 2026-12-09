#!/usr/bin/env bash

chr() {
  local tmp
  printf -v tmp '%03o' "$1"
  printf \\"$tmp"
}

ord() {
    printf %d "'$1"
}

main() {
    local input rot result A Z a z c ord
    input=$1
    rot=$2
    result=''
    A=$(ord A)
    Z=$(ord Z)
    a=$(ord a)
    z=$(ord z)
    for (( i = 0; i < ${#input}; ++i )); do
        c=${input:$i:1}
        ord=$(ord "$c")
        if [[ $ord -ge $A && $ord -le $Z ]]; then
            (( ord = (ord - A + rot) % 26 + A ))
        elif [[ $ord -ge $a && $ord -le $z ]]; then
            (( ord = (ord - a + rot) % 26 + a ))
        fi
        result=${result}$(chr "$ord")
    done
    echo "$result"
}

main "$@"
