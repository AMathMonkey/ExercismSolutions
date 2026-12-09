Red [
	description: {"Pangram" exercise solution for exercism platform}
	author: "AMathMonkey"
]

lower: charset [#"a" - #"z"]

is-pangram: function [sentence] [
	chars: parse lowercase sentence [
		collect [
			some [keep lower | skip]
		]
	]
	26 = length? unique chars
]
