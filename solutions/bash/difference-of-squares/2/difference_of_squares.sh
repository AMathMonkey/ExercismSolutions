#!/usr/bin/env bash

square_of_sum() {
    printf '%d\n' "$(( ($1 * ($1 + 1) / 2) ** 2 ))"
}

sum_of_squares() {
    printf '%d\n' "$(( $1 * ($1 + 1) * (2 * $1 + 1) / 6 ))"
}

difference() {
    printf '%d\n' "$(( $(square_of_sum "$1") - $(sum_of_squares "$1") ))"
}

case "$1" in
    (square_of_sum) square_of_sum "$2";;
    (sum_of_squares) sum_of_squares "$2";;
    (difference) difference "$2";;
esac
