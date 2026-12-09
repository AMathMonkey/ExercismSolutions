// Package gigasecond contains one function that adds a gigasecond to a given time
package gigasecond

import "time"

var gigasecond, _ = time.ParseDuration("1000000000s")

// AddGigasecond accepts a time and returns the time it would be one thousand million seconds later.
func AddGigasecond(t time.Time) time.Time {
	return t.Add(gigasecond)
}
