MAPPINGS = {
    3: 'Pling',
    5: 'Plang',
    7: 'Plong',
}

def convert(number):
    result = []
    for n, s in MAPPINGS.items():
        if number % n == 0:
            result.append(s)
    return "".join(result) if result else str(number)
