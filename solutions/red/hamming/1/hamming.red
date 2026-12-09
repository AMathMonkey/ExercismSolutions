Red [
	description: {"Hamming" exercise solution for exercism platform}
	author: "AMathMonkey"
]

distance: function [strand1	strand2] [
	if (length? strand1) <> (length? strand2) [cause-error 'user 'message "strands must be of equal length"]
	result: 0
	repeat n length? strand1 [
		if (pick strand1 n) <> (pick strand2 n) [result: result + 1]
    ]
	result
]
