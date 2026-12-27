method TwoPiles(a: nat, b: nat) {
  var x, y := a, b;
  while x > 0 && y > 0
    decreases x + y
  {
    if x < y { y := y - 1; } else { x := x - 1; }
  }
}
