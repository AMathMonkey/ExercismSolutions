USING: kernel calendar calendar.parser calendar.format io io.streams.string continuations ;
IN: gigasecond

: gigasecond-after ( moment -- moment )
     [ read-ymd [ "T" expect read-hms ] [ drop 0 0 0 ] recover 0 eons <timestamp> ] with-string-reader
     1,000,000,000 seconds time+ 
     [ dup YYYY-MM-DD "T" write hh:mm:ss ] with-string-writer ;
