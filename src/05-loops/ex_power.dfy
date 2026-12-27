function Power(b: int, e: nat): int {
  if e == 0 then 1 else b * Power(b, e - 1)
}

method ComputePower(b: int, e: nat) returns (p: int)
  ensures p == Power(b, e)
{
  p := 1;
  for i := 0 to e
    invariant p == Power(b, i)
  {
    p := p * b;
  }
}
