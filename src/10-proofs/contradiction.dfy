lemma EvenSquareEvenRoot(n: int)
  requires n * n % 2 == 0
  ensures n % 2 == 0
{
  if n % 2 == 1 {                 // suppose it were odd...
    var k := n / 2;
    assert n == 2 * k + 1;
    assert n * n == 2 * (2 * k * k + 2 * k) + 1;
    assert false;                 // ...then n * n is odd too
  }
}
