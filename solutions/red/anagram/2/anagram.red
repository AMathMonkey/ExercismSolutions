Red [
	description: {"Anagram" exercise solution for exercism platform}
	author: "AMathMonkey"
]

find-anagrams: function [subject candidates] [
    sorted: sort copy lowercase subject
    collect [foreach can candidates [
    	can1: lowercase copy can
        if all [can1 <> subject  sorted == sort can1] [keep can]
    ]]
]
