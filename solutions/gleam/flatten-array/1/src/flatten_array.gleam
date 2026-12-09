import gleam/list

pub type NestedList(a) {
  Null
  Value(a)
  List(List(NestedList(a)))
}

pub fn flatten(nested_list: NestedList(a)) -> List(a) {
  case nested_list {
    Value(v) -> [v]
    List([head, ..tail]) -> list.append(flatten(head), list.flat_map(tail, flatten)) 
    _ -> []
  }
}
