Imports System.Collections.Generic

Public Module MatchingBrackets
    Public Function IsPaired(ByVal input As String) As Boolean
        Dim stack As New Stack(of char)
        For Each c As char In input
            Select c
                Case "{"c, "["c, "("c
                    stack.Push(c)
                Case "}"c
                    If stack.Count = 0 OrElse stack.Pop() <> "{"c Then Return False 
                Case "]"c
                    If stack.Count = 0 OrElse stack.Pop() <> "["c Then Return False
                Case ")"c
                    If stack.Count = 0 OrElse stack.Pop() <> "("c Then Return False  
            End Select
        Next
        Return stack.Count = 0
    End Function
End Module
