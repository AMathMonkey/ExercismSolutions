use context essentials2020 # Don't delete this line when using Pyret on Exercism 

provide: distance end

fun distance(first-strand, second-strand) block:
  len = string-length(first-strand)
  when not(string-length(second-strand) == len):
    raise("Strands must be of equal length.")
  end
  for fold(s from 0, i from range(0, len)):
    s + if string-char-at(first-strand, i) == string-char-at(second-strand, i): 0 else: 1 end
  end
end
