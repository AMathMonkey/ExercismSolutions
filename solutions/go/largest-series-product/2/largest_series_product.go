package lsproduct

import (
    "strconv"
    "errors"
)

func LargestSeriesProduct(digits string, span int) (int64, error) {
    if len(digits) < span {
        return -1, errors.New("span must be smaller than string length")
    }
    if span < 0 {
        return -1, errors.New("span must not be negative")
    }
	ints := make([]int, len(digits))
    for i, d := range digits {
        x, err := strconv.Atoi(string(d))
        if err != nil {
            return -1, err
        }
        ints[i] = x
    }
    max := int64(0)
    for i := 0; i < len(ints) - span + 1; i++ {
        if prod := prodOfInts(ints[i : i + span]); prod > max {
            max = prod
        }
    }
    return max, nil
}

func prodOfInts(ints []int) int64 {
    prod := int64(1)
    for _, j := range ints {
        prod *= int64(j)
    }
	return prod
}