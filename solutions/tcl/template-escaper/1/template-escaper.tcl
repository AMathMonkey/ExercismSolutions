proc literalTemplate {} {
    return {Hello, $user! Run [status] for details.}
}

proc formatGreeting {name} {
    return "Hello, $name! Your name has [string length $name] characters."
}

proc backupFilename {prefix} {
    return "${prefix}_backup.txt"
}

proc formatReceipt {item price} {
    return "Item: \"$item\"\nCost:\t\$$price \[paid\]"
}

proc formatBadge {label} {
    return "\[[string toupper $label]\]"
}
