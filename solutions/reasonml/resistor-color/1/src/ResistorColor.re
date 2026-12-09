type color =
  | Black
  | Brown
  | Red
  | Orange
  | Yellow
  | Green
  | Blue
  | Violet
  | Grey
  | White;

let order = [| Black, Brown, Red, Orange, Yellow, Green, Blue, Violet, Grey, White |];

let colorCode = color => {
  List.init(Array.length(order), i => i)
  |> List.find(i => order[i] == color)
};
