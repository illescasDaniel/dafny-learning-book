predicate Sorted(s: seq<int>) {
  forall i :: 0 <= i < |s| - 1 ==> s[i] < s[i + 1]
}

lemma SortedMeansWhatIThink() {
  assert Sorted([1, 2, 2, 9]);
}
