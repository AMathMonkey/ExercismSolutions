#!/usr/bin/env bash

ALL=(eggs peanuts shellfish strawberries tomatoes chocolate pollen cats)

LIST=()
for ((i = 0; i < ${#ALL[@]}; ++i)); do
    if (( $1 & (1 << i) )); then
        LIST+=("${ALL[$i]}")
    fi
done

case $2 in
    (list)
        echo "${LIST[@]}"
        ;;
    (allergic_to) 
        (
            for allergen in "${LIST[@]}"; do
                [[ $3 == "$allergen" ]] && exit 0 
            done
            exit 1
        ) && echo true || echo false
        ;;
esac
