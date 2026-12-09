def recur: if . <= 0 then 0 else . % 2 + (. / 2 | recur) end;
.number | recur
