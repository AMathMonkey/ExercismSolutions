import gleam/order.{type Order}
import gleam/float
import gleam/list

pub type City {
  City(name: String, temperature: Temperature)
}

pub type Temperature {
  Celsius(Float)
  Fahrenheit(Float)
}

pub fn fahrenheit_to_celsius(f: Float) -> Float {
  {f -. 32.} /. 1.8
}

pub fn compare_temperature(left: Temperature, right: Temperature) -> Order {
  case left, right {
    Celsius(f1), Celsius(f2) -> float.compare(f1, f2)
    Fahrenheit(f1), Fahrenheit(f2) -> float.compare(f1, f2)
    Fahrenheit(f1), Celsius(f2) -> float.compare(fahrenheit_to_celsius(f1), f2)
    Celsius(f1), Fahrenheit(f2) -> float.compare(f1, fahrenheit_to_celsius(f2))
  }
}

pub fn sort_cities_by_temperature(cities: List(City)) -> List(City) {
  list.sort(cities, fn(c1, c2) {compare_temperature(c1.temperature, c2.temperature)})
}
