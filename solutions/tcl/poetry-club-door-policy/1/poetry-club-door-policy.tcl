proc frontDoorResponse {line} {
    string index $line 0
}

proc frontDoorPassword {word} {
    string totitle $word
}

proc backDoorResponse {line} {
    string index [string trim $line] end
}

proc backDoorPassword {word} {
    string cat [string totitle $word] {, please}
}
