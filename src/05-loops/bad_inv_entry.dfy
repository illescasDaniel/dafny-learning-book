method Fill() {
  var i := 0;
  while i < 10
    invariant 1 <= i <= 10
  {
    i := i + 1;
  }
}
