ghost predicate Divides(d: int, n: int) {
  exists k: int :: n == k * d
}

lemma DividesSum(d: int, a: int, b: int)
  requires Divides(d, a) && Divides(d, b)
  ensures Divides(d, a + b)
{
  var j: int :| a == j * d;     // let j be a number such that a == j * d
  var k: int :| b == k * d;     // let k be a number such that b == k * d
  assert a + b == (j + k) * d;  // so j + k is the number we need
}
