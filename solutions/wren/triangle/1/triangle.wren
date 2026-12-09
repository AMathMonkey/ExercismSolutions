class Triangle {
  construct new(a, b, c) {
    _valid = a > 0 && b > 0 && c > 0 && a + b >= c && a + c >= b && b + c >= a
    if (_valid) {
      _a = a
      _b = b
      _c = c
    }
  }
  isEquilateral { _valid && (_a == _b && _b == _c) }
  isIsosceles { _valid && (_a == _b || _a == _c || _b == _c) }
  isScalene { _valid && (_a != _b && _b != _c && _a != _c) }
}
