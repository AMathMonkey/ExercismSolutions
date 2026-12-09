proc addGigasecond {datetime} {
    clock format [expr {[clock scan $datetime] + 1_000_000_000}] -format {%Y-%m-%dT%H:%M:%S}
}
