let eggCount = (n) => {
  let rec recur = (n1, acc) =>
    if (n1 == 0) acc else recur(n1 lsr 1, acc + (n1 land 1));
  recur(n, 0);
};
