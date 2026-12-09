import ballerina/http;
import ballerina/io;

final http:Client brainyQuoteClient = check new ("http://localhost:9095/brainyquote");
final http:Client legacyClient = check new ("http://localhost:6060/legacyquote");

public function main() returns error? {
    string|error quoteRes = brainyQuoteClient->get("/");
    if quoteRes is error {
        io:println(quoteRes.message());
    } else {
        io:println(quoteRes);
    }

    string|error legacyRes = legacyClient->get("/");
    if legacyRes is error {
        io:println(legacyRes.message());
    } else {
        io:println(legacyRes);
    }
    _ = check legacyRes;
}
