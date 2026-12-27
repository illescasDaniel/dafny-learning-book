// The definition: clear and simple
function Factorial(n: nat): nat {
  if n == 0 then 1 else n * Factorial(n - 1)
}

// The worker: `acc` carries the answer so far
function {:tailrecursion} Go(n: nat, acc: nat): nat {
  if n == 0 then acc else Go(n - 1, acc * n)
}

// The wrapper: callers never see `acc`
function FastFactorial(n: nat): nat {
  Go(n, 1)
}

// What the worker does for ANY acc, not only for 1
lemma GoIsRight(n: nat, acc: nat)
  ensures Go(n, acc) == acc * Factorial(n)
{
  if n > 0 {
    GoIsRight(n - 1, acc * n);
  }
}

lemma SameAnswer(n: nat)
  ensures FastFactorial(n) == Factorial(n)
{
  GoIsRight(n, 1);
}

method Main() {
  print FastFactorial(20), "\n";
}
