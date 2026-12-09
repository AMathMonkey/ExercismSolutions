Red [
	description: {"Eliud's Eggs" exercise solution for exercism platform}
	author: "AMathMonkey"
]

egg-count: function [number] [
	result: 0
	while [number > 0] [
		if number and 1 = 1 [result: result + 1]
		number: shift-right number 1
    ]
	result
]
