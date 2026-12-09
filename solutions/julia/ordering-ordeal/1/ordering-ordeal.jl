function sortquantity!(qty)
    res = sortperm(qty, rev=true)
    permute!(qty, res)
    res
end
    
sortcustomer(cust, srtperm) = cust[srtperm]

function production_schedule!(cust, qty)
    perm = sortquantity!(qty)
    sortcustomer(cust, perm), sortperm(perm)
end
