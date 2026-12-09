// Package weather provides a single function that forecasts the weather 
// condition of a city in Goblinocus.
package weather

// CurrentCondition stores a string describing the weather conditions
// of the city for which a forecast was most recently requested.
var CurrentCondition string

// CurrentLocation stores a string containing the name of
// the city for which a forecast was most recently requested.
var CurrentLocation string

// Forecast accepts a city name and a weather condition
// then sets the respective global variables to these values
// and returns a formatted string combining the inputs into a
// single string, a weather forecast.
func Forecast(city, condition string) string {
	CurrentLocation, CurrentCondition = city, condition
	return CurrentLocation + " - current weather condition: " + CurrentCondition
}
