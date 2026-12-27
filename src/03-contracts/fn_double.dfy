function Double(x: int): int {
  x + x
}

method Test() {
  var d := Double(4);
  assert d == 8;       // no ensures needed
}
