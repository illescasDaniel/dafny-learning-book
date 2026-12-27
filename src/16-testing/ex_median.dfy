function One(b: bool): int { if b then 1 else 0 }

method Median(a: int, b: int, c: int) returns (m: int)
  ensures m == a || m == b || m == c
  // at least two of the three are on each side (or equal)
  ensures One(a <= m) + One(b <= m) + One(c <= m) >= 2
  ensures One(a >= m) + One(b >= m) + One(c >= m) >= 2
{
  m := if a <= b <= c || c <= b <= a then b
       else if b <= a <= c || c <= a <= b then a
       else c;
}
