USING: kernel sets sequences unicode ;
IN: isogram

: isogram? ( phrase -- ? )
    >lower [ letter? ] filter [ members length ] [ length ] bi = ;
