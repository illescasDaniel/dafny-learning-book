lemma Toolbox(a: int, b: int)
  requires a > 0 && b > 0
  ensures a * b > 0
{
  assert a * b >= a by {       // a sub-proof kept in a box
    assert b >= 1;
  }
}

lemma ForallProof(s: seq<int>)
  requires forall x :: x in s ==> x > 0
  ensures forall i :: 0 <= i < |s| ==> s[i] * 2 > s[i]
{
  forall i | 0 <= i < |s|      // prove it for one arbitrary i
    ensures s[i] * 2 > s[i]
  {
    assert s[i] in s;
  }
}
