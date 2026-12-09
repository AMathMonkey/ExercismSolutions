Red [
	description: {"Difference of Squares" exercise solution for exercism platform}
	author: "AMathMonkey"
]

square-of-sum: function [number] [
	number * (number + 1) / 2 ** 2
]

sum-of-squares: function [number] [
	number * (number + 1) * (2 * number + 1) / 6
]

difference-of-squares: function [number] [
	subtract square-of-sum number sum-of-squares number
]
