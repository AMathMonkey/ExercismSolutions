package airportrobot

import "fmt"

type Greeter interface {
    LanguageName() string
    Greet(name string) string
}

func SayHello(name string, greeter Greeter) string {
    return fmt.Sprint("I can speak ", greeter.LanguageName(), ": ", greeter.Greet(name))
}

type Italian struct {}

func (i Italian) LanguageName() string {
    return "Italian"
}

func (i Italian) Greet(name string) string {
    return fmt.Sprint("Ciao ", name, "!")
}

type Portuguese struct {}

func (p Portuguese) LanguageName() string {
    return "Portuguese"
}

func (p Portuguese) Greet(name string) string {
    return fmt.Sprint("Olá ", name, "!")
}
