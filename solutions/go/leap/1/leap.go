// Package leap contains one function that determines whether a year is a leap year.
package leap

// IsLeapYear accepts a year and returns whether or not the year is a leap year.
func IsLeapYear(year int) bool {
    return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
}
