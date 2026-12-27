function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

method Test(n: nat) {
  assert Sum(n) == n * (n + 1) / 2;
}
