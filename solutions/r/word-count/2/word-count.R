word_count <- function(input)
  as.list(table(regmatches(tolower(input), gregexpr("\\w(?:'?\\w)*", input))))
