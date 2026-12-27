function {:tailrecursion} Fib(n: nat): nat {
  if n < 2 then n else Fib(n - 1) + Fib(n - 2)
}
