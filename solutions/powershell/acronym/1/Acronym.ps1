Function Get-Acronym() {
    <#
    .SYNOPSIS
    Get the acronym of a phrase.

    .DESCRIPTION
    Given a phrase, return the string acronym of that phrase.
    "As Soon As Possible" => "ASAP"
    
    .PARAMETER Phrase
    The phrase to get the acronym from.
    
    .EXAMPLE
    Get-Acronym -Phrase "As Soon As Possible"
    #>
    [CmdletBinding()]
    Param (
        [string]$Phrase
    )
    $Result = @()
    foreach ($Word in ($Phrase | Select-String -AllMatches -Pattern "[^ -]+").Matches.Value) {
        $Result += ($Word | Select-String -Pattern "[A-Za-z]").Matches.Value.ToUpper()
    }
    return $Result | Join-String -Separator ""
}