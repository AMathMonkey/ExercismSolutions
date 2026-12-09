def sumOfSquares: . * (. + 1) * (2 * . + 1) / 6;
def squareOfSum: . * (. + 1) / 2 | . * .;

.input.number as $n 
| if .property == "squareOfSum" then $n | squareOfSum
elif .property == "sumOfSquares" then $n | sumOfSquares
else $n | squareOfSum - sumOfSquares end 
