USING: kernel macros quotations sequences ;
IN: signal-stencils

MACRO: twice ( quot -- compound )
    dup append ;

MACRO: repeat-quot ( quot n -- compound )
    swap <repetition> [ ] concat-as ;

MACRO: compose-many ( array -- compound )
    [ ] concat-as ;

MACRO: each-literal ( seq quot -- compound )
    swap [ swap curry ] with map [ ] concat-as ;