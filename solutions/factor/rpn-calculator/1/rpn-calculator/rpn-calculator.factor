USING: kernel math sequences arrays assocs ;
IN: rpn-calculator

ERROR: zero-divisor-error ;

: add-op ( stack -- new-stack )
   [ last2 + 1array ] keep 2 head* prepend ;

: multiply-op ( stack -- new-stack )
   [ last2 * 1array ] keep 2 head* prepend ;

: apply-op ( stack op -- new-stack )
   call( stack -- new-stack ) ;

: evaluate ( stack ops -- final-stack )
    [ apply-op ] each ;

: evaluate-named ( stack ops names -- final-stack )
    [ over at ] map nip evaluate ; 

: divide-op ( stack -- new-stack )
    [ last zero? ] 1check [ zero-divisor-error ] when
    [ last2 / 1array ] keep 2 head* prepend ;
