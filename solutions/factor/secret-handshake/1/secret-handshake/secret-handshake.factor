USING: kernel math sequences sequences.extras ;
IN: secret-handshake

CONSTANT: mappings { "wink" "double blink" "close your eyes" "jump" }

: commands ( number -- actions )
    [ mappings [ bit? nip ] with filter-index ] keep mappings length bit? [ reverse ] when ;
