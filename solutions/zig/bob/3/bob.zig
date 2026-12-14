const std = @import("std");
const ascii = std.ascii;
const trim = std.mem.trim;

pub fn response(s: []const u8) []const u8 {
    const trimmed = trim(u8, s, &ascii.whitespace);
    if (trimmed.len == 0) return "Fine. Be that way!";
    var contains_letters = false;
    var is_all_caps = true;
    for (trimmed) |c| {
        if (!contains_letters and ascii.isAlphabetic(c)) contains_letters = true;
        if (is_all_caps and ascii.isLower(c)) is_all_caps = false;
    }
    const ends_with_question_mark = trimmed[trimmed.len - 1] == '?';
    if (contains_letters and is_all_caps) 
        return 
            if (ends_with_question_mark) "Calm down, I know what I'm doing!"
            else "Whoa, chill out!";
    if (ends_with_question_mark) return "Sure.";
    return "Whatever.";
}
