USING: kernel sequences splitting ascii strings ;
IN: acronym

: abbreviate ( phrase -- acronym )
    " -" split
    [ [ Letter? ] find nip ] map sift 
    >string >upper ;
