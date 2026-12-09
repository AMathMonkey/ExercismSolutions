class Matrix
  constructor: (description) ->
    @rows = (parseInt(i) for i in row.split ' ' for row in description.split '\n')

  row: (index) -> @rows[index - 1]

  column: (index) -> row[index - 1] for row in @rows

module.exports = Matrix
