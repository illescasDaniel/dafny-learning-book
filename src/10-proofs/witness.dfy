ghost predicate Divides(d: int, n: int) {
  exists k: int :: n == k * d
}

lemma DividesSum(d: int, a: int, b: int)
  requires Divides(d, a) && Divides(d, b)
  ensures Divides(d, a + b)
{
  var j: int :| a == j * d;    // unpack: name the hidden number
  var k: int :| b == k * d;
  assert a + b == (j + k) * d; // repack: offer a new witness
}
