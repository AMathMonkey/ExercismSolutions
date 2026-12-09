USING: kernel io io.files io.encodings.utf8 sequences ;
IN: vltava-weather-watch

: read-readings ( path -- readings )
    utf8 file-lines ;

: latest-reading ( path -- reading )
    read-readings last ;

: log-text ( path -- text )
    utf8 file-contents ;

: record-reading ( reading path -- )
    utf8 [ print ] with-file-appender ;

: rewrite-log ( readings path -- )
    utf8 set-file-lines ;
