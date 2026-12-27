function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

method ComputeSum(n: nat) returns (total: nat)
  ensures total == Sum(n)
{
  total := 0;
  var i := 0;
  while i < n
    invariant 0 <= i <= n
    invariant total == Sum(i)
  {
    i := i + 1;
    total := total + i;
  }
}
