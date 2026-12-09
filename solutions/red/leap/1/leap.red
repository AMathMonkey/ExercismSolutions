Red [
	description: {"Leap" exercise solution for exercism platform}
	author: "" ; you can write your name here, in quotes
]

leap: function [year] [
	year % 4 = 0 and (year % 100 <> 0 or (year % 400 = 0))
]
