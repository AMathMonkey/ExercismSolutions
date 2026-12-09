Red [
	description: {"Anagram" exercise solution for exercism platform}
	author: "AMathMonkey"
]

find-anagrams: function [subject candidates] [
    sorted: sort copy lowercase subject
    result: make block! length? candidates
    foreach can candidates [
    	can1: lowercase copy can
        if can1 <> subject [
            if (sort can1) == sorted [append result can]
        ]
    ]
    result
]
