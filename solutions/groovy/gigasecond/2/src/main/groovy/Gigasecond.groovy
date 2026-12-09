import java.time.LocalDate
    
class Gigasecond {

    static add(moment) {
        if (moment in LocalDate) moment = moment.atStartOfDay()
        moment.plusSeconds(1_000_000_000)
    }
}
