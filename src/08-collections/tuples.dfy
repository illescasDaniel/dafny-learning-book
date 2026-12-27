function MinMax(a: int, b: int): (int, int) {
  if a <= b then (a, b) else (b, a)
}

method Main() {
  var pair := MinMax(9, 4);
  assert pair.0 == 4 && pair.1 == 9;   // parts are numbered from 0

  var (lo, hi) := MinMax(9, 4);        // or unpack them into names
  print lo, " ", hi, "\n";
}
