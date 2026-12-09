create_inventory(items) =
    foldl(mergewith!(+), Dict(i => 1) for i in items; init=Dict())

add_items(inventory, items) =
    foldl(mergewith!(+), Dict(i => 1) for i in items; init=inventory)

decrement_items(inventory, items) =
    foldl(
        mergewith!((a, b) -> @show max(a + b, 0)), 
        Dict(i => -1) for i in items if haskey(inventory, i); 
        init=inventory)

remove_item(inventory, item) = delete!(inventory, item)

list_inventory(inventory) =
    sort([p for p in inventory if p.second > 0]; by=x -> x.first)
    