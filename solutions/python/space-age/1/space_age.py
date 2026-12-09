class SpaceAge:
    def __init__(self, seconds):
        self.seconds = seconds

    def _do_conversion(self, factor):
        return round(self.seconds / 31557600 / factor, 2)

    def on_mercury(self):
        return self._do_conversion(0.2408467)

    def on_venus(self):
        return self._do_conversion(0.61519726)

    def on_earth(self):
        return self._do_conversion(1.0)

    def on_mars(self):
        return self._do_conversion(1.8808158)

    def on_jupiter(self):
        return self._do_conversion(11.862615)

    def on_saturn(self):
        return self._do_conversion(29.447498)

    def on_uranus(self):
        return self._do_conversion(84.016846)

    def on_neptune(self):
        return self._do_conversion(164.79132)
