def all_names:
  . as $in | keys | sort_by(tonumber) | map($in[.]) | flatten;

def grades:
  reduce .[] as [$name, $grade] ({};
    if all_names | index($name) | not then 
      .[$grade | tostring] |= (. // []) + [$name] 
    end) 
  | map_values(sort);

def grade($n):
  grades | .[$n | tostring] // [];

if .property == "roster" then
  .input.students | grades | all_names
else
  .input as $i | $i.students | grade($i.desiredGrade)
end
