class ResistorColorDuo
  @ORDER = ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white']
  @value: (colors) ->
    [tens, ones] = colors
    (@ORDER.indexOf tens) * 10 + @ORDER.indexOf ones

module.exports = ResistorColorDuo
