.legacy 
| to_entries 
| map((.key | tonumber) as $value
      | .value | map({key: ascii_downcase, $value}))
| flatten
| from_entries
