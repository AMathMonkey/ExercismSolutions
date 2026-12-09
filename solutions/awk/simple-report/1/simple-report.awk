BEGIN {
    FS = ","
}

{
    avg = (($3 $4) + ($5 $6)) / 2
    print "#" $1 ", " $2 " = " avg 
}
