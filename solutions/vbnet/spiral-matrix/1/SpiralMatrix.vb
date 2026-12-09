Imports System

Public Class SpiralMatrix
  Enum Direction
    Up
    Right
    Down
    Left
  End Enum
  
  Shared Function Advance(ByVal row As Integer, ByVal col As Integer, ByVal dir As Direction) As (Integer, Integer)
    Select dir
      Case Direction.Up : Return (row - 1, col)
      Case Direction.Down : Return (row + 1, col)
      Case Direction.Left : Return (row, col - 1)
      Case Else : Return (row, col + 1)
    End Select
  End Function

  Shared Function Rotate(ByVal dir As Direction) As Integer
    Select Case dir
      Case Direction.Right : Return Direction.Down
      Case Direction.Down : Return Direction.Left
      Case Direction.Left : Return Direction.Up
      Case Else : Return Direction.Right
    End Select
  End Function

  Public Shared Function GetMatrix(ByVal size As Integer) As Integer(,)
    Dim grid(,) = New Integer(size - 1, size - 1) {}
    Dim dir = Direction.Right
    Dim row = 0
    Dim col = 0
    For i = 1 To size * size
      grid(row, col) = i
      Dim a = Advance(row, col, dir)
      If a.Item1 < 0 OrElse a.Item1 = size OrElse a.Item2 < 0 OrElse a.Item2 = size OrElse grid(a.Item1, a.Item2) <> 0
        dir = Rotate(dir)
        a = Advance(row, col, dir)
      End If
      row = a.Item1
      col = a.Item2
    Next
    Return grid
  End Function  
End Class
