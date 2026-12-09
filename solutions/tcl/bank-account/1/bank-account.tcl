oo::class create BankAccount {
    variable isOpen balance

    constructor {} {
        set isOpen false
        set balance 0
    }

    method open {} {
        if {$isOpen} {error {account is already open}}
        set isOpen true
    }

    method close {} {
        if {!$isOpen} {error {account is not open}}
        set isOpen false
        set balance 0
    }

    method balance {} {
        if {!$isOpen} {error {account is not open}}
        return $balance
    }

    method deposit {amount} {
        if {!$isOpen} {error {account is not open}}
        if {$amount < 0} {error {invalid amount}}
        incr balance $amount
    }

    method withdraw {amount} {
        if {!$isOpen} {error {account is not open}}
        if {$balance < $amount} {error {insufficient funds}}
        if {$amount < 0} {error {invalid amount}}
        incr balance -$amount
    }
}
