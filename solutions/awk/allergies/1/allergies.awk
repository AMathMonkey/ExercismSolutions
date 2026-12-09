BEGIN {
    allergies["eggs"] = 1
    allergies["peanuts"] = 2
    allergies["shellfish"] = 4 
    allergies["strawberries"] = 8
    allergies["tomatoes"] = 16
    allergies["chocolate"] = 32
    allergies["pollen"] = 64
    allergies["cats"] = 128

    order[1] = "eggs"
    order[2] = "peanuts"
    order[3] = "shellfish"
    order[4] = "strawberries"
    order[5] = "tomatoes"
    order[6] = "chocolate"
    order[7] = "pollen"
    order[8] = "cats"

    FS = ","
}
END {
    if ($2 == "allergic_to") print(and($1, allergies[$3]) > 0 ? "true" : "false")
    else if ($2 == "list") {
        first = 1
        for (i = 1; i <= 8; ++i) {
            k = order[i]
            if (and($1, allergies[k]) > 0) {
                if (first) {
                    printf "%s", k
                    first = 0
                } else printf ",%s", k
            }
        }
    }
}
