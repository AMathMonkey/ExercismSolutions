export function valid(digitString: string): boolean {
  if (!digitString.match(/^[0-9 ]+$/)) return false;
  const digits = digitString.match(/[0-9]/g) || []
  if (digits.length < 2) return false;
  let sum = 0
  for (let i = digits.length - 1; i >= 0; --i) {
    if ((digits.length - 1 - i) % 2 != 0) {
      const digit = parseInt(digits[i], 10) * 2
      sum += digit - (digit > 9 ? 9 : 0)
    } else sum += parseInt(digits[i], 10)
  }
  return sum % 10 == 0
}
