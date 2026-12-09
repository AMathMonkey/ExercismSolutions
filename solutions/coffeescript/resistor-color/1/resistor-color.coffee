class ResistorColor
  @colorCode: (color) -> (do @colors).indexOf color

  @colors: -> ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue', 'violet', 'grey', 'white']

module.exports = ResistorColor
