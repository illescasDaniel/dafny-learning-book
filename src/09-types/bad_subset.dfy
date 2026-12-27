type Percent = x: int | 0 <= x <= 100

method Charge(p: Percent) returns (q: Percent) {
  q := p + 1;
}
