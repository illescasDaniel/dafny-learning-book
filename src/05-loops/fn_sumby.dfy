function Sum(n: nat): (total: nat) {
  if n == 0 then 0 else n + Sum(n - 1)
} by method {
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

method Main() {
  assert Sum(3) == 6;            // uses the top half
  print Sum(1_000_000), "\n";    // runs the loop
}
