function clean_ingredients(dish_name, dish_ingredients)
    dish_name, Set(dish_ingredients)
end

function check_drinks(drink_name, drink_ingredients)
    "$(drink_name) $(isdisjoint(drink_ingredients, ALCOHOLS) ? "Mocktail" : "Cocktail")"
end

function categorize_dish(dish_name, dish_ingredients)
    category = if dish_ingredients ⊆ VEGAN
        "VEGAN"
    elseif dish_ingredients ⊆ VEGETARIAN
        "VEGETARIAN"
    elseif dish_ingredients ⊆ PALEO
        "PALEO"
    elseif dish_ingredients ⊆ KETO
        "KETO"
    elseif dish_ingredients ⊆ OMNIVORE
        "OMNIVORE"
    else
        throw(DomainError(dish_ingredients, "ingredients don't fit into any category"))
    end
    "$(dish_name): $category"
end

function tag_special_ingredients(dish)
    name, ings = dish
    name, SPECIAL_INGREDIENTS ∩ ings
end

function compile_ingredients(dishes)
    reduce(∪, dishes, init=Set())
end

function separate_appetizers(dishes, appetizers)
    setdiff(dishes, appetizers)
end

function singleton_ingredients(dishes, intersection)
    setdiff(compile_ingredients(dishes), intersection)
end
