lemma {:axiom} TrustMe(n: nat)
  ensures n * n >= n

method Risky(x: int) {
  assume {:axiom} x > 0;
  assert x >= 1;
}
