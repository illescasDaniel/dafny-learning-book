function Swapped(s: seq<int>, i: nat, j: nat): seq<int>
  requires i < |s| && j < |s|
{
  s[i := s[j]][j := s[i]]
}

method Test() {
  var before := [10, 20, 30];
  var after := Swapped(before, 0, 2);
  assert after == [30, 20, 10];
  assert before == [10, 20, 30];     // still there
}
