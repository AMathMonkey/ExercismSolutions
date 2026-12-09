enum Triangle {
    EQUILATERAL
    ISOSCELES
    SCALENE
}

Function Get-Triangle() {
    <#
    .SYNOPSIS
    Determine if a triangle is equilateral, isosceles, or scalene.

    .DESCRIPTION
    Given 3 sides of a triangle, return the type of that triangle if it is a valid triangle.
    
    .PARAMETER Sides
    The lengths of a triangle's sides.

    .EXAMPLE
    Get-Triangle -Sides @(1,2,3)
    Return: [Triangle]::SCALENE
    #>
    
    [CmdletBinding()]
    Param (
        [double[]]$Sides
    )
    $a, $b, $c = $Sides
    if ($a -le 0 -or $b -le 0 -or $c -le 0) {
        throw 'All side lengths must be positive.'
    }
    if ($a + $b -lt $c -or $a + $c -lt $b -or $b + $c -lt $a) {
        throw 'Side lengths violate triangle inequality.'
    } 
    if ($a -eq $b -and $b -eq $c) {
        [Triangle]::EQUILATERAL
    } elseif ($a -eq $b -or $b -eq $c -or $a -eq $c) {
        [Triangle]::ISOSCELES
    } else {
        [Triangle]::SCALENE
    }
}