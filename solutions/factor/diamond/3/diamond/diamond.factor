USING: kernel math ranges sequences sequences.repeating ;
IN: diamond

: mirror ( seq -- mirrored-seq )
  dup but-last-slice reverse append ;

: rows ( letter -- rows )
    CHAR: A over [a..b]
    [ 
      [ drop CHAR: A - 1 + " " swap repeat ]
      [ [ - ] keep spin [ set-nth ] keep ] 
      2bi mirror
    ] with map mirror ;
