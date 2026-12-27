proc formatLabel {text} {
    const tag NOTE
    return "\[$tag\] $text"
}

proc buildLine {prefix first second} {
    append prefix {: } $first {, } $second
    return $prefix
}

proc lookupPreset {name} {
    const preset_short {1 line}
    const preset_medium {5 lines}
    const preset_long {20 lines}
    set preset_$name
}

proc clearScratch {label} {
    set scratch $label
    unset scratch
    unset -nocomplain scratch stale_cache
    return "cleared: $label"
}
