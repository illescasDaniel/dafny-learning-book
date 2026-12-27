function Double(x: int): int {
  x + x
}

method Quadruple(x: int) returns (y: int)
  ensures y == Double(Double(x))
{
  y := 4 * x;
}
