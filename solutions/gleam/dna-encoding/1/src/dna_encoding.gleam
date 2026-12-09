import gleam/list

pub type Nucleotide {
  Adenine
  Cytosine
  Guanine
  Thymine
}

pub fn encode_nucleotide(nucleotide: Nucleotide) -> Int {
  case nucleotide {
    Adenine -> 0
    Cytosine -> 1
    Guanine -> 2
    Thymine -> 3
  }
}

pub fn decode_nucleotide(nucleotide: Int) -> Result(Nucleotide, Nil) {
  case nucleotide {
    0 -> Ok(Adenine)
    1 -> Ok(Cytosine)
    2 -> Ok(Guanine)
    3 -> Ok(Thymine)
    _ -> Error(Nil)
  }
}

pub fn encode(dna: List(Nucleotide)) -> BitArray {
  list.fold(dna, <<>>, fn(acc, n) {<<acc:bits, encode_nucleotide(n):2>>})
}

pub fn decode(dna: BitArray) -> Result(List(Nucleotide), Nil) {
  recursive_decode(dna, [])
}

fn recursive_decode(rest: BitArray, result: List(Nucleotide)) -> Result(List(Nucleotide), Nil) {
  case rest {
    <<>> -> Ok(list.reverse(result))
    <<enc:2, rest:bits>> -> {
      case decode_nucleotide(enc) {
        Ok(n) -> recursive_decode(rest, [n, ..result])
        Error(_) -> Error(Nil)
      }
    }
    _ -> Error(Nil)
  }
}
