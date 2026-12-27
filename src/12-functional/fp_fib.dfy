function Fib(n: nat): nat {
  if n < 2 then n else Fib(n - 1) + Fib(n - 2)
}

// a and b are two neighbours in the sequence.
// Each step moves both one place along.
function {:tailrecursion} FibGo(n: nat, a: nat, b: nat): nat {
  if n == 0 then a else FibGo(n - 1, b, a + b)
}

// Start at place k, take n steps, and you are at k + n
lemma FibGoIsRight(n: nat, k: nat)
  ensures FibGo(n, Fib(k), Fib(k + 1)) == Fib(k + n)
{
  if n > 0 {
    FibGoIsRight(n - 1, k + 1);
  }
}

function FastFib(n: nat): nat
  ensures FastFib(n) == Fib(n)
{
  FibGoIsRight(n, 0);
  FibGo(n, 0, 1)
}

method Main() {
  print FastFib(90), "\n";
}
