fn divisible(divisor: u32, dividend: u32) bool { 
    return @rem(divisor, dividend) == 0; 
}

pub fn isLeapYear(year: u32) bool {
    return divisible(year, 4) and (!divisible(year, 100) or divisible(year, 400));
}
