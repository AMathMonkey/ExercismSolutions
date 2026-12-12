include std/map.e

enum TREE_PARENT, TREE_CHILDREN
function degree1Relationships(sequence tree)
  map res = new()
  for i = 1 to length(tree) do
    sequence family = append(tree[i][TREE_CHILDREN], tree[i][TREE_PARENT])
    for j = 1 to length(family) do
      for k = j + 1 to length(family) do
        nested_put(res, {family[j], family[k]}, 1)
        nested_put(res, {family[k], family[j]}, 1)
      end for
    end for
  end for
  return res
end function

enum KEY, VALUE
function relationships(sequence tree)
  map res = degree1Relationships(tree)
  integer changed
  loop do
    changed = 0
    sequence snapshot = pairs(res)
    for i = 1 to length(snapshot) do
      sequence p1 = snapshot[i][KEY]
      map p1RelMap = snapshot[i][VALUE]
      sequence p1Rel = pairs(p1RelMap)
      for j = 1 to length(p1Rel) do
        sequence p2 = p1Rel[j][KEY]
        integer p2Dist = p1Rel[j][VALUE]
        map p2RelMap = get(res, p2)
        sequence p2Rel = pairs(p2RelMap)
        for k = 1 to length(p2Rel) do
          sequence p3 = p2Rel[k][KEY]
          if equal(p1, p3) then
            continue
          end if
          integer p3Dist = p2Dist + p2Rel[k][VALUE]
          if get(p1RelMap, p3, p3Dist + 1) > p3Dist then
            put(p1RelMap, p3, p3Dist)
            changed = 1
          end if
        end for
      end for
    end for
  until not changed
  end loop
  return res
end function

public function degreeOfSeparation(sequence familyTree, sequence personA, sequence personB)
  map r = relationships(familyTree)
  return nested_get(r, {personA, personB}, -1)
end function
