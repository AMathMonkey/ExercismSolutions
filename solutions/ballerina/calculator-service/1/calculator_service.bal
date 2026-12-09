import ballerina/http;

# + operand1 - Is a float used as the first operand in an equation
# + operand2 - Is a float used as the second operand in an equation
# + operator - Is a string that represents the operator
public type Calculation record {|
    float operand1;
    float operand2;
    string operator;
|};

# + result - The result of the operation
# + expression - The evaluated expression that used to calculate the result
public type Response record {|
    float result;
    string expression;
|};

service / on new http:Listener(9090) {

    // Add HTTP resource function to accept a POST request on path '/calc'
    // The function should accept the above Calculation record as the payload and return a generic json object
    resource function post calc(Calculation c) returns Response {
        final float result;
        match c.operator {
            "+" => {result = c.operand1 + c.operand2;}
            "-" => {result = c.operand1 - c.operand2;}
            "*" => {result = c.operand1 * c.operand2;}
            "/" => {result = c.operand1 / c.operand2;}
            _ => {result = 0f;}
        }
        return {
            result: result,
            expression: c.operand1.toString() + c.operator + c.operand2.toString()
        };
    }
}
