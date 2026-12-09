def trim: sub("^\\s+"; "") | sub("\\s+$"; "");

def message:
  . / ": " | .[1] | trim
;

def log_level:
  .[index("[") + 1 : index("]")] | ascii_downcase
;

def reformat:
  "\(message) (\(log_level))"
;
