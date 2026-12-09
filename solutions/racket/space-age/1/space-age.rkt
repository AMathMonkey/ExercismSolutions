#lang racket

(provide on-mercury
         on-venus
         on-earth
         on-mars
         on-jupiter
         on-saturn
         on-uranus
         on-neptune)

(define (on-planet planet seconds)
  (/ seconds
    (case planet
      [(mercury) 0.2408467]
      [(venus) 0.61519726]
      [(earth) 1.0]
      [(mars) 1.8808158]
      [(jupiter) 11.862615]
      [(saturn) 29.447498]
      [(uranus) 84.016846]
      [(neptune) 164.79132])
    31557600))

(define on-mercury (curry on-planet 'mercury))
(define on-venus (curry on-planet 'venus))
(define on-earth (curry on-planet 'earth))
(define on-mars (curry on-planet 'mars))
(define on-jupiter (curry on-planet 'jupiter))
(define on-saturn (curry on-planet 'saturn))
(define on-uranus (curry on-planet 'uranus))
(define on-neptune (curry on-planet 'neptune))
