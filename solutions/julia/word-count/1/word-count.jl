function wordcount(sentence)
    words = eachmatch(r"([\p{L}\p{N}]'?)*[\p{L}\p{N}]+", lowercase(sentence))
    foldl(mergewith!(+), Dict(m.match => 1) for m in words; init=Dict())
end
