Red [
	description: {"Pangram" exercise solution for exercism platform}
	author: "AMathMonkey"
]

lower: charset [#"a" - #"z"]

is-pangram: function [sentence] [
	seen: make bitset!
	count: 0
	foreach c lowercase sentence [
		if all [find lower c  not find seen c] [
			insert seen c
			count: count + 1
        ]
	]
	count = 26
]
