function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

lemma Gauss(n: nat)
  ensures 2 * Sum(n) == n * (n + 1)
{
  if n > 0 {
    calc {
      2 * Sum(n);
    ==  // unfold the definition
      2 * (n + Sum(n - 1));
    ==
      2 * n + 2 * Sum(n - 1);
    == { Gauss(n - 1); }   // the induction hypothesis
      2 * n + (n - 1) * n;
    ==
      n * (n + 1);
    }
  }
}
