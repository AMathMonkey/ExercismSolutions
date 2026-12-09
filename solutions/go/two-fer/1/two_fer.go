// Package twofer contains one function that generates a simple string 
// about sharing a two-for-one cookie offer with someone else. 
package twofer

// ShareWith accepts someone's name as an argument, and returns a formatted string
// about sharing one of your cookies with them.
// If name is blank, "you" is used instead.
func ShareWith(name string) string {
	if len(name) == 0 {
        name = "you"
    }
    return "One for " + name + ", one for me."
}
