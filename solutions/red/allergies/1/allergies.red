Red [
	description: {"Allergies" exercise solution for exercism platform}
	author: "AMathMonkey"
]

allergies: ["eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats"]

allergic-to: func [item	score /local i] [
	i: (index? find allergies item) - 1
	(score and (2 ** i)) > 0
]

list: func [score /local result] [
	result: []
	forall allergies [
		if score and (2 ** ((index? allergies) - 1)) > 0 [
			append result first allergies
		]
    ]
	result
]
