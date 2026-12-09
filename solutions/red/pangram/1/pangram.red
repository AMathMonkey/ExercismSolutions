Red [
	description: {"Pangram" exercise solution for exercism platform}
	author: "AMathMonkey"
]

is-pangram: function [sentence] [
	letter: charset [#"a" - #"z"]
	chars: probe parse lowercase sentence [
		collect [
			some [keep letter | skip]
		]
	]
	(length? unique chars) = 26
]
