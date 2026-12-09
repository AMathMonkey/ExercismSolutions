Red [
	description: {"Allergies" exercise solution for exercism platform}
	author: "AMathMonkey"
]

allergies: ["eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats"]

allergic-to: function [item	score] [
	to-logic find list score item
]

list: function [score] [
	collect [
		forall allergies [
    		if positive? and~ score shift-left 1 subtract index? allergies 1 [
    			keep first allergies
    		]
        ]
    ]
]
