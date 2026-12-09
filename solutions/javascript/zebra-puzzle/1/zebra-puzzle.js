function* permutations(string) {
  if (string.length < 2) yield string;
  for (let i = 0; i < string.length; i++) {
    const remainingChars = string.slice(0, i) + string.slice(i + 1, string.length);
    for (const permutation of permutations(remainingChars)) yield string[i] + permutation;
  }
}

function validate(colors, nationalities, pets, drinks, smokes) {
  if (colors && !colors.includes('ig')) return false; // 6
  if (colors && nationalities && Math.abs(colors.indexOf('b') - nationalities.indexOf('n')) != 1) return false; // 15
  if (nationalities && nationalities.indexOf('n') != 0) return false; // 10
  if (drinks && drinks.indexOf('m') != 2) return false; // 9
  if (colors && nationalities && colors.indexOf('r') != nationalities.indexOf('e')) return false; // 2
  if (pets && nationalities && pets.indexOf('d') != nationalities.indexOf('s')) return false; // 3
  if (colors && drinks && colors.indexOf('g') != drinks.indexOf('c')) return false; // 4
  if (nationalities && drinks && nationalities.indexOf('u') != drinks.indexOf('t')) return false; // 5
  if (smokes && pets && smokes.indexOf('o') != pets.indexOf('s')) return false; // 7
  if (colors && smokes && colors.indexOf('y') != smokes.indexOf('k')) return false; // 8
  if (pets && smokes && Math.abs(pets.indexOf('f') - smokes.indexOf('c')) != 1) return false; // 11
  if (pets && smokes && Math.abs(pets.indexOf('h') - smokes.indexOf('k')) != 1) return false; // 12
  if (smokes && drinks && smokes.indexOf('l') != drinks.indexOf('o')) return false; // 13
  if (nationalities && smokes && nationalities.indexOf('j') != smokes.indexOf('p')) return false; // 14
  return true;
}

const NATIONALITY_MAPPING = {
  e: 'Englishman',
  u: 'Ukrainian',
  j: 'Japanese',
  n: 'Norwegian',
  s: 'Spaniard',
};

export class ZebraPuzzle {
  constructor() {
    for (const colorsP of permutations('rgbyi')) {
      if (!validate(colorsP)) continue;
      for (const nationalitiesP of permutations('njuse')) {
        if (!validate(colorsP, nationalitiesP)) continue;
        for (const petsP of permutations('hfsdz')) {
          if (!validate(colorsP, nationalitiesP, petsP)) continue;
          for (const drinksP of permutations('tmocw')) {
            if (!validate(colorsP, nationalitiesP, petsP, drinksP)) continue;
            for (const smokesP of permutations('koclp')) {
              if (validate(colorsP, nationalitiesP, petsP, drinksP, smokesP)) {
                this.colors = colorsP;
                this.nationalities = nationalitiesP;
                this.pets = petsP;
                this.drinks = drinksP;
                this.smokes = smokesP;
                return;
              } 
            }
          }
        }
      }
    }
  }

  waterDrinker() {
    return NATIONALITY_MAPPING[this.nationalities[this.drinks.indexOf('w')]];
  }

  zebraOwner() {
    return NATIONALITY_MAPPING[this.nationalities[this.pets.indexOf('z')]];
  }
}