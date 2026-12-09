USING: kernel sequences qw ;
IN: resistor-color

: colors ( -- seq )
    qw{ black brown red orange yellow green blue violet grey white } ;

: color>code ( color -- n )
    colors index ;
