# These variables are initialized on the command line (using '-v'):
# - name

BEGIN {
    for (i = 0; i < 128; ++i) ord[sprintf("%c", i)] = i
    offset = ord[substr(name, 1, 1)] - ord["A"]
    mappings["R"] = "radishes"
    mappings["C"] = "clover"
    mappings["G"] = "grass"
    mappings["V"] = "violets"
}

{
    for (i = 1; i <= 2; ++i)
        result = result (result ? " " : "") mappings[substr($0, i + offset * 2, 1)]
}

END {print result}