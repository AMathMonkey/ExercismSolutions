#!/usr/bin/env bash

RES=0
N=$1

while (( N )); do
    (( RES += (N & 1), N >>= 1 ))
done

echo "$RES"
