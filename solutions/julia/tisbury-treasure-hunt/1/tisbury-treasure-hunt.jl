get_coordinate(line) = line[2]

convert_coordinate(coordinate) = (coordinate[1], coordinate[2])

compare_records(azara_record, rui_record) = 
    convert_coordinate(azara_record[2]) == rui_record[2]

create_record(azara_record, rui_record) = 
    if compare_records(azara_record, rui_record)
        (treasure, coordinate) = azara_record
        (location, _, quadrant) = rui_record
        (coordinate, location, quadrant, treasure)
    else
        ()
    end
