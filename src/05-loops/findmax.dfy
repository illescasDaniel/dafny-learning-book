method FindMax(s: seq<int>) returns (m: int)
  requires |s| > 0
  ensures forall k :: 0 <= k < |s| ==> s[k] <= m
  ensures m in s
{
  m := s[0];
  for i := 1 to |s|
    invariant forall k :: 0 <= k < i ==> s[k] <= m
    invariant m in s
  {
    if s[i] > m {
      m := s[i];
    }
  }
}
