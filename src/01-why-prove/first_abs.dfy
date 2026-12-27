method Abs(x: int) returns (y: int)
  ensures y >= 0
  ensures y == x || y == -x
{
  if x < 0 {
    return -x;
  }
  return x;
}

method Main() {
  var a := Abs(-42);
  assert a >= 0;     // checked before the program ever runs
  print "The absolute value is ", a, "\n";
}
