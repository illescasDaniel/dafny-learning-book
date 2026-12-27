method Dedup(s: seq<int>) returns (r: seq<int>)
  ensures forall x :: x in r <==> x in s
  ensures forall i, j :: 0 <= i < j < |r| ==> r[i] != r[j]
{
  r := [];
  for i := 0 to |s|
    invariant forall x :: x in r <==> x in s[..i]
    invariant forall i, j :: 0 <= i < j < |r| ==> r[i] != r[j]
  {
    if s[i] !in r {
      r := r + [s[i]];
    }
  }
}
