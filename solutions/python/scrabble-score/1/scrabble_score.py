mappings = {}
for c in "AEIOULNRST": mappings[c] = 1
for c in "DG": mappings[c] = 2
for c in "BCMP": mappings[c] = 3
for c in "FHVWY": mappings[c] = 4
mappings['K'] = 5
for c in "JX": mappings[c] = 8
for c in "QZ": mappings[c] = 10

def score(word):
    sum = 0
    for c in word.upper(): sum += mappings[c]
    return sum
