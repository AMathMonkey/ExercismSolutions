package parsinglogfiles

import "regexp"

var validLine = regexp.MustCompile(`^\[(TRC|DBG|INF|WRN|ERR|FTL)\]`)
var separator = regexp.MustCompile("<[~*=-]*>")
var password = regexp.MustCompile(`(?i)"[^"]*password[^"]*"`)
var eol = regexp.MustCompile(`end-of-line\d+`)
var user = regexp.MustCompile(`User\s+(\w+)`)

func IsValidLine(text string) bool {
	return validLine.MatchString(text)
}

func SplitLogLine(text string) []string {
	return separator.Split(text, -1)
}

func CountQuotedPasswords(lines []string) (count int) {
	for _, line := range lines {
        if password.MatchString(line) {
            count++
        }
    }
    return count
}

func RemoveEndOfLineText(text string) string {
	return eol.ReplaceAllLiteralString(text, "")
}

func TagWithUserName(lines []string) []string {
    result := make([]string, len(lines))
	for i, l := range lines {
        if match := user.FindStringSubmatch(l); match != nil {
        	result[i] = "[USR] " + match[1] + " " + l
        } else {
            result[i] = l
        }
    }
    return result
}
