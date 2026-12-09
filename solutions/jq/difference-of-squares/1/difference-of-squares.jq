def sumOfSquares: . * (. + 1) * (2 * . + 1) / 6;

def squareOfSum: . * (. + 1) / 2 | . * .;

def differenceOfSquares: squareOfSum - sumOfSquares;

if .property == "squareOfSum" then .input.number | squareOfSum
elif .property == "sumOfSquares" then .input.number | sumOfSquares
else .input.number | differenceOfSquares end 
