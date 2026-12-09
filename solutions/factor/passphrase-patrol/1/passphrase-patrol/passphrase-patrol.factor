USING: kernel regexp ;
IN: passphrase-patrol

CONSTANT: badge-code-regexp R/ [A-Z]{2}-\d{4}/

: valid-badge? ( badge -- ? )
    badge-code-regexp matches? ;

: badge-codes ( line -- codes )
    badge-code-regexp all-matching-subseqs ;

: digit-count ( string -- n )
    R/ \d/ count-matches ;

: redact ( line -- line' )
    R/ pass=\S*/ "pass=****" re-replace ;
