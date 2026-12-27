function Max(a: int, b: int): int {
  if a > b then a else b
}

method Test(a: int, b: int) {
  assert Max(3, 7) == 7;
  assert Max(a, b) >= a && Max(a, b) >= b;
}
