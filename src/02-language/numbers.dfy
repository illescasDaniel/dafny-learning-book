method Numbers() {
  // int has no upper limit, so it never overflows
  var big := 1_000_000_000_000_000_000_000;
  assert big + 1 > big;

  // nat is int without the negatives
  var n: nat := 7;

  // Division rounds so that the remainder is never negative
  assert  7 / 2 ==  3 &&  7 % 2 == 1;
  assert -7 / 2 == -4 && -7 % 2 == 1;

  // real is exact: no floating-point surprises
  assert 0.1 + 0.2 == 0.3;

  // Comparisons chain, like in maths
  assert 0 <= n < 10;

  // Implication: "if left then right"
  assert n > 5 ==> n > 3;
}
