predicate Sorted(s: seq<int>) {
  forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j]
}

// Checked by the verifier. Nothing runs.
lemma SortedMeansWhatIThink() {
  assert Sorted([1, 2, 2, 9]);
  assert Sorted([]);
  var bad := [3, 1];
  assert bad[0] > bad[1];
  assert !Sorted(bad);
}
