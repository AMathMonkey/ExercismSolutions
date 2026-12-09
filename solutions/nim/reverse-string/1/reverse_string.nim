import sugar
import strutils
  
proc reverse*(s: string): string =
  let mySeq = collect:
    for i in countdown(s.high, s.low): s[i]
  mySeq.join
