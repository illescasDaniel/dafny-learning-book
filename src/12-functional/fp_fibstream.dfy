codatatype Stream<T> = More(head: T, tail: Stream<T>)

// Every Fibonacci number, one after another, for ever
function Fibonacci(current: nat, next: nat): Stream<nat> {
  More(current, Fibonacci(next, current + next))
}

function Take<T>(n: nat, s: Stream<T>): seq<T> {
  if n == 0 then [] else [s.head] + Take(n - 1, s.tail)
}

function Nth<T>(n: nat, s: Stream<T>): T {
  if n == 0 then s.head else Nth(n - 1, s.tail)
}

// The textbook definition, to compare against
function Fib(n: nat): nat {
  if n < 2 then n else Fib(n - 1) + Fib(n - 2)
}

// Element number n of the stream really is Fib(n)
lemma StreamIsFib(n: nat, k: nat)
  ensures Nth(n, Fibonacci(Fib(k), Fib(k + 1))) == Fib(k + n)
{
  if n > 0 {
    StreamIsFib(n - 1, k + 1);
  }
}

method Main() {
  print Take(10, Fibonacci(0, 1)), "\n";
  print Nth(90, Fibonacci(0, 1)), "\n";
}
