//
// This is only a SKELETON file for the 'Reverse String' exercise. It's been provided as a
// convenience to get you started writing code faster.
//

export const reverseString = (s) => {
  const result = [];
  for (let i = s.length - 1; i >= 0; --i) result.push(s[i]);
  return result.join('');
};
