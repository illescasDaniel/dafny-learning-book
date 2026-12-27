function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

method Test(n: nat)
  requires n > 0
{
  assert Sum(10) == 55;               // plain numbers: fine
  assert Sum(n) == n + Sum(n - 1);    // one step: fine
}
