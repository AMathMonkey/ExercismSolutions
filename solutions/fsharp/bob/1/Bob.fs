module Bob
open System

let response (input: string): string =
    let trimmed = input.Trim()
    if trimmed.Length = 0 then "Fine. Be that way!"
    else
        let yelling = 
            String.exists Char.IsAsciiLetter trimmed
            && not (String.exists Char.IsAsciiLetterLower trimmed)
        let question = trimmed[trimmed.Length - 1] = '?'
        if yelling && question then "Calm down, I know what I'm doing!"
        elif yelling then "Whoa, chill out!"
        elif question then "Sure."
        else "Whatever."