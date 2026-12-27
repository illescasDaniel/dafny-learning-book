function Sum(n: nat): nat {
  if n == 0 then 0 else n + Sum(n - 1)
}

lemma Gauss(n: nat)
  ensures Sum(n) == n * (n + 1) / 2
{
  if n == 0 {
    // Base case: Sum(0) == 0. Nothing to add.
  } else {
    // Step: assume it for n - 1 by calling the lemma
    Gauss(n - 1);
  }
}
