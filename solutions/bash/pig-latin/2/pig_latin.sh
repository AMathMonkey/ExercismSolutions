#!/usr/bin/env bash

vowels='a e i o u'
vowelsAndY="${vowels} y"
initialVowelSounds="${vowels} xr yt"

translateWord() {
    local word="$1"
    for v in $initialVowelSounds; do
        [[ $word = $v* ]] && { echo "${word}ay"; return; }
    done
    local initConsonants=''
    for (( i = 0; i < ${#word}; ++i )); do
        local c="${word:$i:1}"
        [[ $vowelsAndY = *$c* ]] && break
        initConsonants="$initConsonants$c"
    done
    local restOfWord="${word:${#initConsonants}}"
    if [[ $restOfWord = u* && $initConsonants = *q ]]; then
        echo "${restOfWord:1}${initConsonants:0:${#initConsonants}-1}quay"
    elif [[ -z $initConsonants && $restOfWord = y* ]]; then
        echo "${restOfWord:1}yay"
    else
        echo "$restOfWord${initConsonants}ay"
    fi
}

output=()
for word in "$@"; do
    output+=("$(translateWord "$word")")
done
echo "${output[@]}"
