function MaxOf(s: seq<int>): (m: int)
  requires |s| > 0
  ensures forall x :: x in s ==> x <= m
  ensures m in s
{
  if |s| == 1 then s[0]
  else
    assert s == [s[0]] + s[1..];
    var rest := MaxOf(s[1..]);
    if s[0] > rest then s[0] else rest
}
