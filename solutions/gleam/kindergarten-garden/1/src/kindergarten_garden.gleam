import gleam/list
import gleam/string

pub type Student {
  Alice
  Bob
  Charlie
  David
  Eve
  Fred
  Ginny
  Harriet
  Ileana
  Joseph
  Kincaid
  Larry
}

pub type Plant {
  Radishes
  Clover
  Violets
  Grass
}

pub fn plants(diagram: String, student: Student) -> List(Plant) {
  let index = 2 * student_to_int(student)
  diagram 
  |> string.split(on: "\n")
  |> list.map(fn (s) { s |> string.to_graphemes |> list.drop(index) |> list.take(2) })
  |> list.flatten
  |> list.filter_map(string_to_plant)
}

fn student_to_int(s: Student) -> Int {
  case s {
    Alice -> 0
    Bob -> 1
    Charlie -> 2
    David -> 3
    Eve -> 4
    Fred -> 5
    Ginny -> 6
    Harriet -> 7
    Ileana -> 8
    Joseph -> 9
    Kincaid -> 10
    Larry -> 11
  }
}

fn string_to_plant(s: String) -> Result(Plant, Nil) {
  case s {
    "R" -> Ok(Radishes)
    "C" -> Ok(Clover)
    "V" -> Ok(Violets)
    "G" -> Ok(Grass)
    _ -> Error(Nil)
  }
}
