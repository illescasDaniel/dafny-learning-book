method Double(x: int) returns (y: int)
  ensures y == x + x
{
  y := x + x;
}

method Test() {
  var d := Double(4);
  assert d == 8;
}
