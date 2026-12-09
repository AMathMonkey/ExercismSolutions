get_vector_of_wagons(args...) = [args...]

function fix_vector_of_wagons(each_wagons_id, missing_wagons)
    first, second, id1, rest... = each_wagons_id
    [id1, missing_wagons..., rest..., first, second]
end

add_missing_stops(route, stops...) =
    Dict(route..., "stops" => [v for (_, v) in stops])

extend_route_information(route; more_route_information...) =
    Dict(route..., more_route_information...)
