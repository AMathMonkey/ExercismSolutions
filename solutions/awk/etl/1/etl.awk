BEGIN {
    PROCINFO["sorted_in"] = "@ind_str_asc"
    FS=":"
}
$1 {
    patsplit($2, letters, /[[:alpha:]]/)
    for (i in letters) RESULT[tolower(letters[i])] = $1
}
END {
    for (i in RESULT) print i "," RESULT[i]
}
