object SpaceAge:
  private def onPlanet(age: Double, ratio: Double): Double = age / 31_557_600 / ratio

  def onEarth(age: Double): Double = onPlanet(age, 1.0)
  def onVenus(age: Double): Double = onPlanet(age, 0.61519726)
  def onMercury(age: Double): Double = onPlanet(age, 0.2408467)
  def onMars(age: Double): Double = onPlanet(age, 1.8808158)
  def onJupiter(age: Double): Double = onPlanet(age, 11.862615)
  def onSaturn(age: Double): Double = onPlanet(age, 29.447498)
  def onUranus(age: Double): Double = onPlanet(age, 84.016846)
  def onNeptune(age: Double): Double = onPlanet(age, 164.79132)
