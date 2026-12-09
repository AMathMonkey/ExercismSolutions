import ballerina/http;
import ballerina/io;

final http:Client brainyQuoteClient = check new ("http://localhost:9095/brainyquote");
final http:Client legacyClient = check new ("http://localhost:6060/legacyquote");

function print(string|error it) {
    if it is error {
        io:println(it.message());
    } else {
        io:println(it);
    }
}

public function main() returns error? {
    string|error res = brainyQuoteClient->get("/");
    print(res);
    res = legacyClient->get("/");
    print(res);
    return check legacyClient->get("/");
}
