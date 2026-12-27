function SumOdds(n: nat): nat {
  if n == 0 then 0 else SumOdds(n - 1) + (2 * n - 1)
}

lemma OddsMakeSquares(n: nat)
  ensures SumOdds(n) == n * n
{
  if n > 0 {
    calc {
      SumOdds(n);
      SumOdds(n - 1) + (2 * n - 1);
      { OddsMakeSquares(n - 1); }
      (n - 1) * (n - 1) + 2 * n - 1;
      n * n;
    }
  }
}
