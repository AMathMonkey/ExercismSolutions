using Dates
import Printf: @sprintf
import Base: +, -, show

struct Clock
    minutes::Int
    Clock(hours::Int, minutes::Int) = new(mod((minutes + hours * 60), 1440))
end

show(io::IO, clock::Clock) = print(io, @sprintf "\"%02d:%02d\"" clock.minutes ÷ 60 clock.minutes % 60)

+(clock::Clock, minutes::Dates.Minute) = Clock(0, clock.minutes + Dates.value(minutes))

-(clock::Clock, minutes::Dates.Minute) = clock + -minutes