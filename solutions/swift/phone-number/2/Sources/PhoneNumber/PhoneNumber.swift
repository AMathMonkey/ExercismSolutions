enum PhoneNumberError: Error {
    case invalidPhoneNumber
}

class PhoneNumber {
  let input: String
  init(_ input: String) {
    self.input = input
  }

  func clean() throws -> String {
    var digits = try self.getDigits()
    if digits.count < 10 || digits.count > 11 {throw PhoneNumberError.invalidPhoneNumber}
    if digits.count == 11 {
      if digits.removeFirst() != "1" {throw PhoneNumberError.invalidPhoneNumber}
    }
    if digits[digits.startIndex].wholeNumberValue! < 2 || digits[digits.index(digits.startIndex, offsetBy: 3)].wholeNumberValue! < 2 {
      throw PhoneNumberError.invalidPhoneNumber
    }
    return digits
  }

  func getDigits() throws -> String {
    var digits = ""
    for c in self.input {
      if "()+-. ".contains(c) {continue}
      if c.isNumber {digits.append(c)}
      else {throw PhoneNumberError.invalidPhoneNumber}
    }
    return digits
  }
}
