method Clamp(x: int, lo: int, hi: int) returns (y: int)
  requires lo <= hi
  ensures lo <= y <= hi
  ensures lo <= x <= hi ==> y == x
  ensures x < lo ==> y == lo
  ensures x > hi ==> y == hi
{
  if x < lo { return lo; }
  if x > hi { return hi; }
  return x;
}
