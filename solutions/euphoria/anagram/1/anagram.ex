include std/text.e
include std/sort.e

public function findAnagrams(sequence subject, sequence candidates)
  subject = lower(subject)
  sequence target = sort(subject)
  sequence result = {}
  for i = 1 to length(candidates) do
    sequence c = lower(candidates[i])
    if not equal(c, subject) and equal(sort(c), target) then
      result = append(result, candidates[i])
    end if
  end for
  return sort(result)
end function
