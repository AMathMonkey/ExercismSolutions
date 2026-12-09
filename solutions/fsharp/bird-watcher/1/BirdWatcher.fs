module BirdWatcher

let lastWeek: int[] = [| 0; 2; 5; 3; 7; 8; 4 |]

let yesterday(counts: int[]): int = counts[counts.Length - 2]

let total(counts: int[]): int = Seq.sum counts

let dayWithoutBirds(counts: int[]): bool = Seq.contains 0 counts

let incrementTodaysCount(counts: int[]): int[] =
  let i = counts.Length - 1
  Array.updateAt i (counts[i] + 1) counts 

let unusualWeek(counts: int[]): bool =
  let indexed = Array.indexed counts
  Seq.forall (fun (i, c) -> if i % 2 <> 0 then c = 0 else true) indexed ||
  Seq.forall (fun (i, c) -> if i % 2 <> 0 then c = 10 else true) indexed ||
  Seq.forall (fun (i, c) -> if i % 2 = 0 then c = 5 else true) indexed
