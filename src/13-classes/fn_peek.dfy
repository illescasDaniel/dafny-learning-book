class Box {
  var items: seq<int>

  constructor () ensures items == [] { items := []; }

  // Looks, and changes nothing
  function Count(): nat
    reads this
  {
    |items|
  }

  // Changes something
  method Add(x: int)
    modifies this
    ensures Count() == old(Count()) + 1
  {
    items := items + [x];
  }
}

method Main() {
  var b := new Box();
  b.Add(7);
  assert b.Count() == 1;
  print b.Count(), "\n";
}
