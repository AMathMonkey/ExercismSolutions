export class InvalidInputError extends Error {
  constructor(message: string = '') {
    super()
    this.message = message || 'Invalid Input'
  }
}

type Direction = 'north' | 'east' | 'south' | 'west'
type Coordinates = [number, number]

const stringIsDirection = (s: string): s is Direction => ['north', 'east', 'south', 'west'].includes(s)

export class Robot {
  dir: Direction
  coords: Coordinates

  constructor(dir: Direction  = 'north', coords: Coordinates = [0, 0]) {
    this.dir = dir
    this.coords = coords
  }
  
  get bearing(): Direction {
    return this.dir
  }

  get coordinates(): Coordinates {
    return this.coords
  }

  place({x, y, direction}: { x: number; y: number; direction: string }) {
    this.coords = [x, y]
    if (stringIsDirection(direction)) this.dir = direction
    else throw new InvalidInputError()
  }

  evaluate(instructions: string) {
    for (const c of instructions) {
      if (c === 'L' || c === 'R') this.#turn(c)
      else if (c === 'A') this.#advance()
      else throw new InvalidInputError()
    }
  }

  #turn(way: 'L' | 'R') {
    switch (this.dir) {
      case 'north':
        this.dir = way === 'R' ? 'east' : 'west'
        break
      case 'east':
        this.dir = way === 'R' ? 'south' : 'north'
        break
      case 'south':
        this.dir = way === 'R' ? 'west' : 'east'
        break
      case 'west':
        this.dir = way === 'R' ? 'north' : 'south'
        break
    }
  }

  #advance() {
    const [x, y] = this.coords
    switch (this.dir) {
      case 'north':
        this.coords = [x, y + 1]
        break
      case 'east':
        this.coords = [x + 1, y]
        break
      case 'south':
        this.coords = [x, y - 1]
        break
      case 'west':
        this.coords = [x - 1, y]
        break
    }
  }
}
