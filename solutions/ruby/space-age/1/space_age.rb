class SpaceAge
    def initialize(seconds)
        @seconds = seconds
    end

    def _do_conversion(factor)
      (@seconds / 31557600.0 / factor).round(2)
    end
      
    def on_mercury
      _do_conversion(0.2408467)
    end

    def on_venus
      _do_conversion(0.61519726)
    end

    def on_earth
      _do_conversion(1.0)
    end

    def on_mars
      _do_conversion(1.8808158)
    end
  
    def on_jupiter
      _do_conversion(11.862615)
    end

    def on_saturn
      _do_conversion(29.447498)
    end

    def on_uranus
      _do_conversion(84.016846)
    end

    def on_neptune
      _do_conversion(164.79132)
    end
end
