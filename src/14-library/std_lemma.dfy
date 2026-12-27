module Demo {
  import Std.Arithmetic.DivMod
  import Std.Arithmetic.Mul

  // Page p of a list, `size` items per page:
  // item number p * size + k is on page p
  lemma PageOfItem(p: nat, size: nat, k: nat)
    requires k < size
    ensures (p * size + k) / size == p
    ensures (p * size + k) % size == k
  {
    DivMod.LemmaFundamentalDivModConverse(p * size + k, size, p, k);
  }

  lemma BiggerFactorBiggerProduct(a: nat, b: nat, c: nat)
    requires a <= b
    ensures a * c <= b * c
  {
    Mul.LemmaMulInequality(a, b, c);
  }
}
