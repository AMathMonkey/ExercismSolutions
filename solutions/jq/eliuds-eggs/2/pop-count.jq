def recur: if . <= 0 then 0 else . % 2 + (. / 2 | floor | recur) end;
.number | recur
