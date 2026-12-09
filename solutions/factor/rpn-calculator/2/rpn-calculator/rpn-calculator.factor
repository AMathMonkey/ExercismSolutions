USING: kernel math sequences arrays assocs ;
IN: rpn-calculator

ERROR: zero-divisor-error ;

: add-op ( stack -- new-stack )
   [ 2 head* ] [ last2 + ] bi suffix ;

: multiply-op ( stack -- new-stack )
   [ 2 head* ] [ last2 * ] bi suffix ;

: apply-op ( stack op -- new-stack )
   call( stack -- new-stack ) ;

: evaluate ( stack ops -- final-stack )
    [ apply-op ] each ;

: evaluate-named ( stack ops names -- final-stack )
    [ over at ] map nip evaluate ; 

: divide-op ( stack -- new-stack )
    [ last zero? ] [ zero-divisor-error ] 1when
    [ 2 head* ] [ last2 / ] bi suffix ;
