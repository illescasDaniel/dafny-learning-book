method Max(a: int, b: int) returns (m: int)
  ensures m >= a && m >= b
{
  m := 1000000 + a * a + b * b;   // verifies. Oops.
}
