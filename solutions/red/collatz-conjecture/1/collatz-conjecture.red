Red [
	description: {"Collatz Conjecture" exercise solution for exercism platform}
	author: "AMathMonkey"
]

steps: function [number] [
	if number < 1 [cause-error 'user 'message "Only positive integers are allowed"]
	result: 0
	while [number <> 1] [
		either odd? number 
			[number: number * 3 + 1]
        	[number: number / 2]
		result: result + 1
    ]
	result
]
