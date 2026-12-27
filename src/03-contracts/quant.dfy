predicate AllPositive(s: seq<int>) {
  forall i :: 0 <= i < |s| ==> s[i] > 0
}

predicate Contains(s: seq<int>, x: int) {
  exists i :: 0 <= i < |s| && s[i] == x
}

predicate Sorted(s: seq<int>) {
  forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j]
}

method Check() {
  assert AllPositive([3, 1, 2]);
  assert Sorted([1, 2, 2, 9]);
}
