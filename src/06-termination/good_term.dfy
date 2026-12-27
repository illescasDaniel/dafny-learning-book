method Climb(target: nat) {
  var n := 0;
  while n < target
    decreases target - n
  {
    n := n + 2;
  }
}
