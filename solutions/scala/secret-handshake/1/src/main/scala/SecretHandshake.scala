object SecretHandshake:
  def commands(n: Int) =
    val result = Seq("wink", "double blink", "close your eyes", "jump")
      .zipWithIndex
      .collect {case (s, i) if ((n >> i) & 1) == 1 => s}
    (if ((n >> 4) & 1) == 1 then result.reverse else result).toList
