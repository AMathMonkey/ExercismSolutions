require 'general/unittest'

PLANETS =: 'Mercury';'Venus';'Earth';'Mars';'Jupiter';'Saturn';'Uranus';'Neptune'
RATIOS =: 0.2408467 0.61519726 1 1.8808158 11.862615 29.447498 84.016846 164.79132

age =: [: %&31557600 ({&RATIOS)@(PLANETS&i.)@<@[%~]
