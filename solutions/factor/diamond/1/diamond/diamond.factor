USING: kernel math ranges sequences sequences.repeating ;
IN: diamond

: rows ( letter -- rows )
    CHAR: A over [a..b]
    [ 
      [ drop CHAR: A - 1 + " " swap repeat ]
      [ [ - ] keep spin [ set-nth ] keep ] 
      2bi 
      [ ] [ but-last-slice reverse ] bi append 
    ] with map 
    [ ] [ but-last-slice reverse ] bi append ;
