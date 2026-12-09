Public Module ReverseString
  Public Function Reverse(inputString As String) As String
    Dim builder As New System.Text.StringBuilder
    For i = inputString.Count - 1 To 0 Step -1
      builder.Append(inputString.Chars(i))
    Next
    Return builder.ToString
  End Function
End Module
