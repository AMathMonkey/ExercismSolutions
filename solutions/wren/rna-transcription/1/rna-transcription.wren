class DNA {
  static mapNucleotide(n) {
    return n == "G" ? "C" :
      n == "C" ? "G" :
      n == "T" ? "A" :
      "U"
  }
  static toRNA(strand) { strand.map{|n| mapNucleotide(n)}.join() }
}
