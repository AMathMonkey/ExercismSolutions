# input: {string} kind of vehicle
# output: {boolean} whether a license is required
def needs_license: IN("car", "truck");

# input: {array of strings} options to consider
# output: {string} a sentence of advice which option to choose
def choose_vehicle: "\(if .[0] <= .[1] then .[0] else .[1] end) is clearly the better choice."; 

# input: {object} with keys "original_price" and "age"
# output: {number} expected resell price in the dealership
def resell_price: .original_price * (if .age < 3 then 0.8 elif .age <= 10 then 0.7 else 0.5 end);
