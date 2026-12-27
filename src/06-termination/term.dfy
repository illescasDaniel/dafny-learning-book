method Countdown(start: nat) {
  var n := start;
  while n > 0
    decreases n          // gets smaller, never below 0
  {
    print n, "...\n";
    n := n - 1;
  }
}

function Gcd(a: nat, b: nat): nat
  decreases b
{
  if b == 0 then a else Gcd(b, a % b)
}
