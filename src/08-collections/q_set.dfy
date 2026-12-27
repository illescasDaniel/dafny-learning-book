method Quiz() {
  assert {1, 1, 2} == {2, 1};
  assert multiset{1, 1, 2} != multiset{2, 1};
}
