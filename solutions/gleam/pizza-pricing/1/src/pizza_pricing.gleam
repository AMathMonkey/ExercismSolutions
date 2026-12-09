pub type Pizza {
  Margherita
  Caprese
  Formaggio
  ExtraSauce(pizza: Pizza)
  ExtraToppings(pizza: Pizza)
}

pub fn pizza_price(pizza: Pizza) -> Int {
  do_pizza_price(0, pizza)
}

fn do_pizza_price(acc: Int, pizza: Pizza) -> Int {
  case pizza {
    Margherita -> acc + 7
    Caprese -> acc + 9
    Formaggio -> acc + 10
    ExtraSauce(pizza) -> do_pizza_price(acc + 1, pizza)
    ExtraToppings(pizza) -> do_pizza_price(acc + 2, pizza)
  }
}

pub fn order_price(order: List(Pizza)) -> Int {
  case order {
    [_] -> do_order_price(3, order)
    [_, _] -> do_order_price(2, order)
    _ -> do_order_price(0, order)
  }
}

fn do_order_price(acc: Int, order: List(Pizza)) -> Int {
  case order {
    [p, ..rest] -> do_order_price(acc + pizza_price(p), rest)
    _ -> acc
  }
}
