get_item(stack, position) = stack[position]
    
set_item!(stack, position, replacement_card) = (stack[position] = replacement_card; stack)

insert_item_at_top!(stack, new_card) = push!(stack, new_card)

remove_item!(stack, position) = deleteat!(stack, position)

remove_item_from_top!(stack) = (pop!(stack); stack)

insert_item_at_bottom!(stack, new_card) = pushfirst!(stack, new_card)

remove_item_at_bottom!(stack) = (popfirst!(stack); stack)
    
check_size_of_stack(stack, stack_size) = length(stack) == stack_size 
