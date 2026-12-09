Red [
	description: {"Grains" exercise solution for exercism platform}
	author: "AMathMonkey"
]

square: function [square] [
	if (square < 1) or (square > 64) [cause-error 'user 'message "square must be between 1 and 64"]
	2 ** (square - 1)
]

total: function [] [
	result: 0
	repeat n 64 [result: result + square n]
	result
]
