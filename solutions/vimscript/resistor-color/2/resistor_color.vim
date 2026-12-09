vim9script
#
# Returns the numeric value of the passed-in resistor band color
#
# Example:
#
#   :echo ColorCode('black')
#   0
#
#   :echo ColorCode('green')
#   5
#
#   :echo ColorCode('white')
#   9
#
def g:ColorCode(color: string): number
  return index(g:Colors(), color)
enddef

#
# Returns a list of resistor color bands by color name
#
# Example:
#
#   :echo Colors()
#   ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white']
#
def g:Colors(): list<string>
  return ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white']
enddef
