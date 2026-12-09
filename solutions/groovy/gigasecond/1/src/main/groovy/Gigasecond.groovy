import java.time.*
    
class Gigasecond {

    static add(moment) {
        if (moment instanceof LocalDate) moment = LocalDateTime.of(moment, LocalTime.MIDNIGHT)
        moment.plusSeconds(1_000_000_000)
    }
}
