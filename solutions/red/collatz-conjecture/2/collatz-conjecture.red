Red [
	description: {"Collatz Conjecture" exercise solution for exercism platform}
	author: "AMathMonkey"
]

steps: function [number] [
	if number < 1 [cause-error 'user 'message "Only positive integers are allowed"]
	result: 0
	while [number <> 1] [
		number: either odd? number [number * 3 + 1] [number / 2]
		result: result + 1
    ]
	result
]
