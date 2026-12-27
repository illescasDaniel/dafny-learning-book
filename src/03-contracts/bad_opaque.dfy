method Double(x: int) returns (y: int)
{
  y := x + x;
}

method Test() {
  var d := Double(4);
  assert d == 8;
}
