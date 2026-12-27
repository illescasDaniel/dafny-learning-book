ghost predicate Divides(d: nat, n: nat) {
  exists k: nat :: n == k * d
}

ghost predicate Prime(p: nat) {
  p >= 2 && forall d: nat :: 2 <= d < p ==> !Divides(d, p)
}

function Factorial(n: nat): (f: nat)
  ensures f >= 1
{
  if n == 0 then 1 else n * Factorial(n - 1)
}

// Every number from 1 to n divides n!
lemma DividesFactorial(d: nat, n: nat)
  requires 1 <= d <= n
  ensures Divides(d, Factorial(n))
{
  if d == n {
    assert Factorial(n) == Factorial(n - 1) * d;
  } else {
    DividesFactorial(d, n - 1);
    var k: nat :| Factorial(n - 1) == k * d;
    assert Factorial(n) == n * (k * d) == (n * k) * d;
  }
}

// Every number from 2 up has a prime divisor
lemma PrimeDivisor(n: nat) returns (p: nat)
  requires n >= 2
  ensures Prime(p) && Divides(p, n)
{
  if Prime(n) {
    assert n == 1 * n;
    return n;
  }
  var d: nat :| 2 <= d < n && Divides(d, n);
  p := PrimeDivisor(d);
  var a: nat :| n == a * d;
  var b: nat :| d == b * p;
  assert n == a * (b * p) == (a * b) * p;
}

// Euclid: whatever n you name, there is a prime above it
lemma AlwaysABiggerPrime(n: nat) returns (p: nat)
  ensures Prime(p) && p > n
{
  var f := Factorial(n);
  p := PrimeDivisor(f + 1);
  if p <= n {
    DividesFactorial(p, n);        // p divides n! ...
    var j: nat :| f == j * p;
    var k: nat :| f + 1 == k * p;  // ... and also n! + 1
    assert (k - j) * p == 1;       // so p divides 1
    assert false;                  // but p is at least 2
  }
}
