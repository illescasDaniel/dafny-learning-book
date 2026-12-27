function Collatz(n: nat): nat
  requires n > 0
  decreases *
{
  if n == 1 then 1
  else if n % 2 == 0 then Collatz(n / 2)
  else Collatz(3 * n + 1)
}
