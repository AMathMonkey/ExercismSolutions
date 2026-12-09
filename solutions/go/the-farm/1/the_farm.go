package thefarm

import (
    "fmt"
    "errors"
)

type InvalidCowsError struct {
    num int
    message string
}

func (err *InvalidCowsError) Error() string {
    return fmt.Sprint(err.num, " cows are invalid: ", err.message)
}

func DivideFood(fc FodderCalculator, numCows int) (float64, error) {
    amount, err := fc.FodderAmount(numCows)
    if err != nil {
        return 0, err
    }
    factor, err := fc.FatteningFactor()
    if err != nil {
        return 0, err
    }
    return (amount * factor) / float64(numCows), nil
}

func ValidateInputAndDivideFood(fc FodderCalculator, numCows int) (float64, error) {
    if numCows <= 0 {
        return 0, errors.New("invalid number of cows")
    }
    return DivideFood(fc, numCows)
}

func ValidateNumberOfCows(numCows int) error {
	if numCows < 0 {
        return &InvalidCowsError {
            num: numCows,
            message: "there are no negative cows",
        }
    }
    if numCows == 0 {
        return &InvalidCowsError {
            num: numCows,
            message: "no cows don't need food",
        }
    }
    return nil
}
