proc canFastAttack {knightIsAwake} {
    expr {!$knightIsAwake}
}

proc canSpy {knightIsAwake archerIsAwake prisonerIsAwake} {
    expr {$knightIsAwake || $archerIsAwake || $prisonerIsAwake}
}

proc canSignalPrisoner {archerIsAwake prisonerIsAwake} {
    expr {!$archerIsAwake && $prisonerIsAwake}
}

proc canFreePrisoner {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    expr {!$archerIsAwake && ($petDogIsPresent || $prisonerIsAwake && !$knightIsAwake)}
}

proc isValidReport {knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent} {
    expr {
        [string is boolean -strict $archerIsAwake] && 
        [string is boolean -strict $knightIsAwake] && 
        [string is boolean -strict $prisonerIsAwake] &&
        [string is boolean -strict $petDogIsPresent]
    }
}
