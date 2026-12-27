method Max(a: int, b: int) returns (m: int)
  ensures m >= a && m >= b     // at least as big as both
  ensures m == a || m == b     // and it is one of them
{
  m := if a > b then a else b;
}
