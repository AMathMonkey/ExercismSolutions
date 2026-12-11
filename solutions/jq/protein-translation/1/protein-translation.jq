({
  "Methionine": ["AUG"],
  "Phenylalanine": ["UUU", "UUC"],
  "Leucine": ["UUA", "UUG"],
  "Serine": ["UCU", "UCC", "UCA", "UCG"],
  "Tyrosine": ["UAU", "UAC"],
  "Cysteine": ["UGU", "UGC"],
  "Tryptophan": ["UGG"],
  "STOP": ["UAA", "UAG", "UGA"]
} | to_entries | reduce .[] as {$key, $value} (
  {}; 
  . + ($value | map({key: ., value: $key}) | from_entries)
)) as $lookup |

def translate($rest):
  if $rest | length != 0 then
    $lookup[$rest[:3]] // ("Invalid codon" | halt_error) as $acid |
    if $acid != "STOP" then
      . + [$acid] | translate($rest[3:])
    end
  end
;

.strand as $strand |
[] | translate($strand)
