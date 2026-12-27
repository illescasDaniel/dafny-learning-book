method Fill() {
  var i := 0;
  while i < 10
    invariant i % 2 == 0
  {
    i := i + 1;
  }
}
