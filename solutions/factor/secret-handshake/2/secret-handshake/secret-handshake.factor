USING: kernel math sequences sequences.extras ;
IN: secret-handshake

: commands ( number -- actions )
   { "wink" "double blink" "close your eyes" "jump" }
   [ [ bit? nip ] with filter-index ] [ length bit? [ reverse ] when ] 2bi ;
