proc dayRate {hourlyRate} {
    expr {$hourlyRate * 8.0}
}

proc applyDiscount {beforeDiscount discount} {
    expr {$beforeDiscount * (100 - $discount) / 100.0}
}

proc monthlyRate {hourlyRate discount} {
    expr {int(ceil([applyDiscount [dayRate $hourlyRate] $discount] * 22))}
}

proc daysInBudget {budget hourlyRate discount} {
    expr {int($budget / [dayRate [applyDiscount $hourlyRate $discount]])}
}

proc adjustBillableDays {days delta} {
    incr days $delta
}
