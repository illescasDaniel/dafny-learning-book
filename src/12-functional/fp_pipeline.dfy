module Shop {
  import Std.Collections.Seq

  datatype Status = Open | Paid | Refunded
  datatype Order = Order(id: nat, cents: int, status: Status)

  function Revenue(orders: seq<Order>): int {
    var paid := Seq.Filter((o: Order) => o.status.Paid?, orders);
    var amounts := Seq.Map((o: Order) => o.cents, paid);
    Seq.FoldLeft((sum, c) => sum + c, 0, amounts)
  }

  method Main() {
    var orders := [Order(1, 25_00, Paid), Order(2, 90_00, Open),
                   Order(3, 17_50, Paid), Order(4, 60_00, Refunded)];
    print Revenue(orders), "\n";
  }
}
