function print_name_badge(id, name, department)
    formatted_id = ismissing(id) ? "" : "[$id] - "
    formatted_dept = isnothing(department) ? "OWNER" : uppercase(department)
    "$(formatted_id)$name - $formatted_dept"
end

salaries_no_id(ids, salaries) =
    sum(s for (i, s) in zip(ids, salaries) if ismissing(i), init=0)
