Public Module TwoFer
    Public Function Speak(Optional ByRef name As String = "you") As String
      Return $"One for {name}, one for me."
    End Function
End Module
