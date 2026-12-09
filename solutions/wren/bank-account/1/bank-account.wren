class BankAccount {
  construct new() {
    _balance = 0
    _open = false
  }

  open() {
    if (_open) die
    _open = !_open
  }

  close() {
    if (!_open) die
    _open = !_open
    _balance = 0
  }

  deposit(amount) {
    if (!_open || amount < 0) die
    _balance = _balance + amount
  }

  withdraw(amount) {
    if (!_open || amount < 0 || amount > _balance) die
    _balance = _balance - amount
  }

  balance {
    if (!_open) die
    return _balance
  }

  die { Fiber.abort("Bank account error") }
}
