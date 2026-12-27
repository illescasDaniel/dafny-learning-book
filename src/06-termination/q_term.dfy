method Quiz(n: nat) {
  var lo, hi := 0, n;
  while lo < hi {
    if lo % 2 == 0 { lo := lo + 1; } else { hi := hi - 1; }
  }
}
