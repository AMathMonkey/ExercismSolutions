USING: kernel math math.order sequences assocs sorting ;
IN: pursers-pantry

: create-inventory ( seq -- inventory )
   H{ } clone [ [ inc-at ] curry each ] keep ;

: add-items ( inventory items -- inventory' )
    swap clone [ [ inc-at ] curry each ] keep ;

: decrement-items ( inventory items -- inventory' )
    swap clone [ [ [ 1 [-] ] ?change-at ] curry each ] keep ;

: remove-item ( inventory item -- inventory' )
    swap clone [ delete-at ] keep ;

: list-inventory ( inventory -- pairs )
    [ nip zero? ] assoc-reject sort-keys >alist ;
