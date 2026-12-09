.legacy 
| to_entries 
| map((.key | tonumber) as $value
      | .value[] | {key: ascii_downcase, $value})
| from_entries
