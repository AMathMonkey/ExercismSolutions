using Random

random_planet() = rand(['D', 'H', 'J', 'K', 'L', 'M', 'N', 'R', 'T', 'Y'])

random_ship_registry_number() = "NCC-$(rand(1000:9999))"

random_stardate() = 41000 + 1000rand()

random_stardate_v2() = rand(41000:0.1:42000)

pick_starships(starships, number_needed) = shuffle(starships)[1:number_needed]
