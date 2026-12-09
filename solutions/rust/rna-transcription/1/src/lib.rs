#[derive(Debug, PartialEq, Eq)]
pub struct Dna {
    dna_string: String,
    rna_string: String,
}

#[derive(Debug, PartialEq, Eq)]
pub struct Rna {
    rna_string: String,
    dna_string: String,
}

impl Dna {
    pub fn new(dna: &str) -> Result<Dna, usize> {
        let mut rna_string = String::new();
        for (i, c) in dna.chars().enumerate() {
            match c {
                'G' => rna_string.push('C'),
                'C' => rna_string.push('G'),
                'T' => rna_string.push('A'),
                'A' => rna_string.push('U'),
                _ => return Err(i)
            }
        }
        Ok(Dna{dna_string: dna.to_string(), rna_string: rna_string})
    }

    pub fn into_rna(self) -> Rna {
        Rna{rna_string: self.rna_string, dna_string: self.dna_string}
    }
}

impl Rna {
    pub fn new(rna: &str) -> Result<Rna, usize> {
        let mut dna_string = String::new();
        for (i, c) in rna.chars().enumerate() {
            match c {
                'C' => dna_string.push('G'),
                'G' => dna_string.push('C'),
                'A' => dna_string.push('T'),
                'U' => dna_string.push('A'),
                _ => return Err(i)
            }
        }
        Ok(Rna{rna_string: rna.to_string(), dna_string: dna_string})
    }
}
