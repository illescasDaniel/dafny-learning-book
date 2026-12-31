function Call(f: int --> int, x: int): int
  requires f.requires(x)
{
  f(x)
}

method Main() {
  var invert := x requires x != 0 => 100 / x;
  print Call(invert, 0), "\n";
}
