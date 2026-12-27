opaque function Score(x: int): int {
  x * x * x + 7 * x + 1
}

method Demo() {
  var y := Score(2);
  assert y == 23 by {
    reveal Score();  // look inside only here
  }
}
