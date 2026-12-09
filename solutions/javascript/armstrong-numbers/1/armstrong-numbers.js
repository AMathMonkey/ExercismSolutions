export const isArmstrongNumber = (n) => {
  const s = n.toString();
  return n === Array.from(s).reduce((acc, d) => acc + (+d) ** s.length, 0);
};
