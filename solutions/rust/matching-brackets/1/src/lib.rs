pub fn brackets_are_balanced(string: &str) -> bool {
    let mut stack = vec![];
    for c in string.chars() {
        match c {
            '[' | '{' | '(' => {stack.push(c);}
            ']' | '}' | ')' => {
                let matching = match stack.pop() {
                    Some('[') => ']',
                    Some('{') => '}',
                    Some('(') => ')',
                    _ => {return false;}
                };
                if c != matching {return false;}
            }
            _ => {}
        }
    }
    stack.is_empty()
}
