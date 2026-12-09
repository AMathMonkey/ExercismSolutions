public function speak(string? name) returns string =>
    string`One for ${name == () ? "you" : name}, one for me.`;
