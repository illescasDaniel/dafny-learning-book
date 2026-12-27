type Percent = x: int | 0 <= x <= 100

method Charge(p: Percent) returns (q: Percent) {
  q := if p < 100 then p + 1 else 100;
}
