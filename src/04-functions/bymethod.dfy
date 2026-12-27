function Fib(n: nat): nat {
  if n < 2 then n else Fib(n - 1) + Fib(n - 2)
} by method {
  var a, b := 0, 1;
  for i := 0 to n
    invariant a == Fib(i) && b == Fib(i + 1)
  {
    a, b := b, a + b;
  }
  return a;
}

method Main() {
  print "Fib(90) = ", Fib(90), "\n";
}
