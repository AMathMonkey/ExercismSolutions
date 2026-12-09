.strings |
if length > 0 then
  ([.[:-1], .[1:]] | transpose | map("For want of a \(.[0]) the \(.[1]) was lost."))
  + ["And all for the want of a \(.[0])."]
end
