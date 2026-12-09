class SpaceAge
  @ratios =
    earth: 1
    mercury: 0.2408467
    venus: 0.61519726
    mars: 1.8808158
    jupiter: 11.862615
    saturn: 29.447498
    uranus: 84.016846
    neptune: 164.79132
    
  @convert = (seconds, planet) -> seconds / @ratios[planet] / 31557600 
  
  @onEarth: (seconds) -> @convert(seconds, 'earth')
  @onMercury: (seconds) -> @convert(seconds, 'mercury')
  @onVenus: (seconds) -> @convert(seconds, 'venus')
  @onMars: (seconds) -> @convert(seconds, 'mars')
  @onJupiter: (seconds) -> @convert(seconds, 'jupiter')
  @onSaturn: (seconds) -> @convert(seconds, 'saturn')
  @onUranus: (seconds) -> @convert(seconds, 'uranus')
  @onNeptune: (seconds) -> @convert(seconds, 'neptune')

module.exports = SpaceAge
