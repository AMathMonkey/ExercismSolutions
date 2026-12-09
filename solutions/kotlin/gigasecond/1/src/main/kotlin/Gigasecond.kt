import java.time.LocalDateTime
import java.time.LocalDate

class Gigasecond(val initDate: LocalDateTime) {
    constructor(ld: LocalDate) : this(ld.atStartOfDay())
    val date: LocalDateTime = initDate.plusSeconds(1000000000)
}
