import gleam/dict.{type Dict}
import gleam/set.{type Set}
import gleam/result
import gleam/list
import gleam/int
import gleam/string

pub type School {
  School(roster: Dict(Int, List(String)), students: Set(String))
}

pub fn create() -> School {
  School(roster: dict.new(), students: set.new())
}

pub fn roster(school: School) -> List(String) {
  dict.keys(school.roster) 
  |> list.sort(int.compare)
  |> list.flat_map(fn(k) {dict.get(school.roster, k) |> result.unwrap([])})
}

pub fn add(
  to school: School,
  student student: String,
  grade grade_int: Int,
) -> Result(School, Nil) {
  let School(roster: roster, students: students) = school
  case set.contains(students, student) {
    True -> Error(Nil)
    False -> {
      let new_grade = list.sort([student, ..grade(school, grade_int)], string.compare)
      Ok(School(
        roster: dict.insert(roster, grade_int, new_grade),
        students: set.insert(students, student)))
    }
  }
}

pub fn grade(school: School, desired_grade: Int) -> List(String) {
  dict.get(school.roster, desired_grade) |> result.unwrap([])
}
