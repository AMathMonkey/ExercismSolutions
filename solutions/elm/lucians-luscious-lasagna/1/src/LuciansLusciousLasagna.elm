module LuciansLusciousLasagna exposing (elapsedTimeInMinutes, expectedMinutesInOven, preparationTimeInMinutes)

expectedMinutesInOven = 40
preparationTimeInMinutes = (*) 2
elapsedTimeInMinutes layers minutes = preparationTimeInMinutes layers + minutes
