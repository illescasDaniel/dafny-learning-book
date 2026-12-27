method Collatz(start: nat)
  requires start > 0
  decreases *            // "I do not promise this ends"
{
  var n := start;
  while n != 1
    invariant n > 0
    decreases *
  {
    n := if n % 2 == 0 then n / 2 else 3 * n + 1;
  }
}
