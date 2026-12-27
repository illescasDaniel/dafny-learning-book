method Quiz(s: seq<int>, f: int -> int)
  requires forall i :: 0 <= i < |s| ==> f(s[i]) == 0
{
  if |s| > 3 { assert f(s[3]) == 0; }
}
