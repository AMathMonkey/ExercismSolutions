ratio("Mercury", 0.2408467).
ratio("Venus", 0.61519726).
ratio("Earth", 1.0).
ratio("Mars", 1.8808158).
ratio("Jupiter", 11.862615).
ratio("Saturn", 29.447498).
ratio("Uranus", 84.016846).
ratio("Neptune", 164.79132).

space_age(Planet, AgeSec, Years) :-
    ratio(Planet, Ratio) -> Years is AgeSec / 31557600 / Ratio.
