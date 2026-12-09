.phrase |
split("[\\s-]+"; "") | 
map(match("[[:alpha:]]").string | ascii_upcase) | 
join("")
