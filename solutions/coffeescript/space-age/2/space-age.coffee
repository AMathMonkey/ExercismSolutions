class SpaceAge
  @convert = (seconds, ratio) -> seconds / ratio / 31557600 
  
  @onEarth: (seconds) -> @convert(seconds, 1)
  @onMercury: (seconds) -> @convert(seconds, 0.2408467)
  @onVenus: (seconds) -> @convert(seconds, 0.61519726)
  @onMars: (seconds) -> @convert(seconds, 1.8808158)
  @onJupiter: (seconds) -> @convert(seconds, 11.862615)
  @onSaturn: (seconds) -> @convert(seconds, 29.447498)
  @onUranus: (seconds) -> @convert(seconds, 84.016846)
  @onNeptune: (seconds) -> @convert(seconds, 164.79132)

module.exports = SpaceAge
