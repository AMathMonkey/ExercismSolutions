.limit as $limit |
reduce range(2; $limit + 1) as $n (
  [range($limit + 1) | false];
  .[select(.[$n] | not) | range(2 * $n; $limit + 1; $n)] = true
) as $marks |
[range(2; $limit + 1) | select($marks[.] | not)]
