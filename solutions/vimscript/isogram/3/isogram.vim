vim9script
#
# Returns 1 if the phrase has no repeating alphabetic characters, 0 otherwise.
# The letters are compared case insensitively.
#
# Example:
#
#   :echo IsIsogram('isogram')
#   1
#
#   :echo IsIsogram('eleven')
#   0
#
def g:IsIsogram(phrase: string): number
    return phrase !~? '\(\a\).*\1' ? 1 : 0
enddef
