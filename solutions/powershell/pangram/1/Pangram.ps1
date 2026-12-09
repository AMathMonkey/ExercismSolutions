Function Invoke-Panagram() {
    <#
    .SYNOPSIS
    Determine if a sentence is a pangram.
    
    .DESCRIPTION
    A pangram is a sentence using every letter of the alphabet at least once.
    
    .PARAMETER Sentence
    The sentence to check
    
    .EXAMPLE
    Invoke-Panagram -Sentence "The quick brown fox jumps over the lazy dog"
    
    Returns: $true
    #>
    [CmdletBinding()]
    Param(
        [string]$Sentence
    )

    $letters = [System.Collections.Generic.HashSet[char]]::new()
    foreach ($letter in [char[]]$Sentence.ToLower()) {
        if ($letter -match '[a-z]') {
            [void]$letters.Add($letter)
        }
    }
    return $letters.Count -eq 26
}
