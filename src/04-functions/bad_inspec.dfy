method Double(x: int) returns (y: int)
  ensures y == x + x
{
  y := x + x;
}

method Quadruple(x: int) returns (y: int)
  ensures y == Double(Double(x))
{
  y := 4 * x;
}
