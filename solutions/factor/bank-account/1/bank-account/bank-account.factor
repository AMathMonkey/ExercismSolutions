USING: kernel typed accessors concurrency.locks math ;
IN: bank-account

TUPLE: bank-account lock open balance ;

: <bank-account> ( -- account: bank-account )
    <lock> f 0 bank-account boa ;

TYPED: open-account ( account: bank-account -- )
    dup lock>> [
        [ open>> ] [ "Cannot open an already opened account" throw ] 1when
        t swap open<<
    ] with-lock ;

TYPED: close-account ( account: bank-account -- )
    dup lock>> [
        [ open>> ] [ "Cannot close an account that was not opened" throw ] 1unless
        f >>open
        0 swap balance<<
    ] with-lock ;

TYPED: balance ( account: bank-account -- n: integer )
    dup lock>> [
        [ open>> ] [ "Cannot check balance of closed account" throw ] 1unless
        balance>>
    ] with-lock ;

TYPED: deposit ( amount: integer account: bank-account -- )
    dup lock>> [
        [ open>> ] [ "Cannot deposit into unopened account" throw ] 1unless
        [ drop 0 >= ] [ "Cannot deposit negative" throw ] 2unless
        [ + ] with change-balance drop
    ] with-lock ;

TYPED: withdraw ( amount: integer account: bank-account -- )
    dup lock>> [
        [ open>> ] [ "Cannot withdraw from unopened account" throw ] 1unless
        [ balance>> <= ] [ "Cannot withdraw more than deposited" throw ] 2unless
        [ drop 0 >= ] [ "Cannot withdraw negative" throw ] 2unless
        [ swap - ] with change-balance drop
    ] with-lock ;
