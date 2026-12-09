USING: kernel sequences math accessors ;
IN: simple-linked-list

ERROR: list-empty ;

TUPLE: linked-list head ;
TUPLE: linked-list-node data next ;

DEFER: list-push

M: linked-list length
    head>> 0 swap [ ] [ [ 1 + ] dip next>> ] while* ;

: <linked-list> ( -- linked-list )
    f linked-list boa ;

: >linked-list ( seq -- linked-list )
    <linked-list> [ list-push ] reduce ;

: linked-list>array ( linked-list -- array )
    head>> { } swap [ ] [ [ data>> suffix ] keep next>> ] while* ;

: list-push ( linked-list value -- linked-list )
    swap head>> linked-list-node boa linked-list boa ;

: list-pop ( linked-list -- linked-list value )
    head>> [ list-empty ] unless* [ next>> linked-list boa ] [ data>> ] bi ;

: list-peek ( linked-list -- value )
    head>> [ list-empty ] unless* data>> ;

: list-reverse ( linked-list -- linked-list )
    head>> f swap [ ] [ dup next>> spin >>next swap ] while* linked-list boa ;
