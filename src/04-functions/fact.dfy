function Factorial(n: nat): nat {
  if n == 0 then 1 else n * Factorial(n - 1)
}

predicate Even(n: int) {
  n % 2 == 0
}

method Test() {
  assert Factorial(5) == 120;
  assert Even(10) && !Even(7);
}
