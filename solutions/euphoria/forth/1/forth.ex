include std/types.e
include std/search.e
include std/sequence.e
include std/convert.e
include std/text.e

enum NUMBER, COLON, SEMICOLON, NAME
enum SUCCESS, FAIL

function parse_int(sequence token)
  integer parsed_int = to_integer(token)
  if parsed_int != 0 or equal(token, "0") or equal(token, "-0") then
    return {SUCCESS, parsed_int}
  else
    return {FAIL}
  end if
end function

function parse_token(sequence token)
  sequence parsed_int = parse_int(token)
  if parsed_int[1] = SUCCESS then
    return {NUMBER, parsed_int[2]}
  elsif equal(token, ":") then
    return {COLON}
  else
    return {NAME, lower(token)}
  end if
end function

function expand_words(sequence word_def_tokens, sequence words)
  integer proceed = 1
  while proceed do
    proceed = 0
    for j = 1 to length(word_def_tokens) do
      object maybe_compound_word = vlookup(word_def_tokens[j], words, 1, 2)
      if sequence(maybe_compound_word) then
        word_def_tokens = replace(word_def_tokens, maybe_compound_word, j)
        proceed = 1
      end if
    end for
  end while
  return word_def_tokens
end function

function evaluate_with_stack(sequence tokens, sequence stack, sequence words)
  integer i = 1
  while i <= length(tokens) do
    sequence token = tokens[i]
    sequence parsed = parse_token(token)
    switch parsed[1] do
      case NUMBER then 
        stack = append(stack, parsed[2])
        i += 1
      case NAME then 
        object func = vlookup(parsed[2], words, 1, 2)
        if equal(func, 0) then
          return {FAIL, "undefined operation"}
        elsif integer(func) then
          sequence result = call_func(func, {stack})
          if result[1] = FAIL then
            return result
          else
            stack = result[2]
          end if
        else
          sequence result = evaluate_with_stack(func, stack, words)
          if result[1] = FAIL then
            return result
          else
            stack = result[2]
          end if
        end if
        i += 1
      case COLON then
        integer start = i + 1
        sequence parsed_int = parse_int(tokens[start])
        if parsed_int[1] = SUCCESS then
          return {FAIL, "illegal operation"}
        end if
        integer end_ = i + 2
        while not equal(tokens[end_], ";") do
          end_ += 1
        end while
        sequence body = slice(tokens, start + 1, end_ - 1)
        body = expand_words(body, words)
        words = prepend(words, {lower(tokens[start]), body})
        i = end_ + 1
    end switch
  end while
  return {SUCCESS, stack}
end function

function dup(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  else
    return {SUCCESS, append(stack, stack[length(stack)])}
  end if
end function

function drop(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  else
    return {SUCCESS, slice(stack, 1, -1)}
  end if
end function

function swap(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  else
    return {SUCCESS, append(append(slice(stack, 1, -2), stack[length(stack)]), stack[length(stack) - 1])}
  end if
end function

function over(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  else
    return {SUCCESS, append(stack, stack[length(stack) - 1])}
  end if
end function

function add(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  else
    return {SUCCESS, append(slice(stack, 1, -2), stack[length(stack) - 1] + stack[length(stack)])}
  end if
end function

function sub(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  else
    return {SUCCESS, append(slice(stack, 1, -2), stack[length(stack) - 1] - stack[length(stack)])}
  end if
end function

function mul(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  else
    return {SUCCESS, append(slice(stack, 1, -2), stack[length(stack) - 1] * stack[length(stack)])}
  end if
end function

function div(sequence stack)
  if length(stack) = 0 then
    return {FAIL, "empty stack"}
  elsif length(stack) = 1 then
    return {FAIL, "only one value on the stack"}
  elsif stack[length(stack)] = 0 then
    return {FAIL, "divide by zero"}
  else
    return {SUCCESS, append(slice(stack, 1, -2), floor(stack[length(stack) - 1] / stack[length(stack)]))}
  end if
end function

constant DEFAULT_WORDS = {
  {"+", routine_id("add")},
  {"-", routine_id("sub")},
  {"*", routine_id("mul")},
  {"/", routine_id("div")},
  {"dup", routine_id("dup")},
  {"drop", routine_id("drop")},
  {"swap", routine_id("swap")},
  {"over", routine_id("over")}
}

public function evaluate(sequence instructions)
  if not ascii_string(instructions) then
    instructions = join(instructions, " ")
  end if
  sequence tokens = split(instructions, " ", 1)
  sequence result = evaluate_with_stack(tokens, {}, DEFAULT_WORDS)
  return result[2]
end function
