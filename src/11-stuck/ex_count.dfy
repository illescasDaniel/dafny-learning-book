function CountZeros(s: seq<int>): nat {
  if |s| == 0 then 0
  else CountZeros(s[..|s| - 1]) + if s[|s| - 1] == 0 then 1 else 0
}

method Count(s: seq<int>) returns (n: nat)
  ensures n == CountZeros(s)
{
  n := 0;
  for i := 0 to |s|
    invariant n == CountZeros(s[..i])
  {
    assert s[..i + 1][..i] == s[..i];
    if s[i] == 0 {
      n := n + 1;
    }
  }
  assert s[..|s|] == s;
}
