function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

lemma Gauss(n: nat)
  ensures Sum(n) == n * (n + 1) / 2
{
  if n > 0 { Gauss(n - 1); }
}

method FastSum(n: nat) returns (total: nat)
  ensures total == Sum(n)
{
  total := n * (n + 1) / 2;   // no loop at all
  Gauss(n);                   // ...and here is why that is right
}
