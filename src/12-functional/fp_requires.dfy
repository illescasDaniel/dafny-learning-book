// Works for any f and x, as long as f accepts x
function Call(f: int --> int, x: int): int
  requires f.requires(x)
{
  f(x)
}

method Main() {
  var invert := x requires x != 0 => 100 / x;

  assert invert.requires(5);    // 5 != 0, so invert accepts it
  print Call(invert, 5), "\n";
}
