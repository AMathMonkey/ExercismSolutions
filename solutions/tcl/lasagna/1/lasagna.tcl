# 1. expectedMinutesInOven
#    Takes no arguments and returns 40.
proc expectedMinutesInOven {} {
    return 40
}

# 2. remainingMinutesInOven actualMinutes
#    Takes the actual minutes the lasagna has been in the oven and returns
#    how many minutes remain.
proc remainingMinutesInOven {actualMinutes} {
    expr {[expectedMinutesInOven] - $actualMinutes}
}

# 3. preparationTimeInMinutes layers
#    Takes the number of layers and returns the preparation time in minutes
#    (2 minutes per layer).
proc preparationTimeInMinutes {layers} {
    expr {2 * $layers}
}

# 4. totalTimeInMinutes layers actualMinutes
#    Takes the number of layers and the actual minutes in the oven, and returns
#    the total working time in minutes.
proc totalTimeInMinutes {layers actualMinutes} {
    expr {[preparationTimeInMinutes $layers] + $actualMinutes}
}
