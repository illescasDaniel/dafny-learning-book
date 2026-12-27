predicate Sorted(s: seq<int>) {
  forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j]
}

method MergeSort(s: seq<int>) returns (r: seq<int>)
  ensures Sorted(r)                       // it is in order
  ensures multiset(r) == multiset(s)      // nothing lost or invented
  decreases |s|
{
  if |s| <= 1 { return s; }
  var mid := |s| / 2;
  assert s == s[..mid] + s[mid..];
  var left := MergeSort(s[..mid]);
  var right := MergeSort(s[mid..]);
  r := Merge(left, right);
}

method Merge(a: seq<int>, b: seq<int>) returns (r: seq<int>)
  requires Sorted(a) && Sorted(b)
  ensures Sorted(r)
  ensures multiset(r) == multiset(a) + multiset(b)
{
  r := [];
  var i, j := 0, 0;
  while i < |a| || j < |b|
    invariant 0 <= i <= |a| && 0 <= j <= |b|
    invariant Sorted(r)
    // everything still waiting is at least as big as what we placed
    invariant forall x, k :: 0 <= x < |r| && i <= k < |a| ==> r[x] <= a[k]
    invariant forall x, k :: 0 <= x < |r| && j <= k < |b| ==> r[x] <= b[k]
    invariant multiset(r) == multiset(a[..i]) + multiset(b[..j])
    decreases |a| - i + |b| - j
  {
    if j == |b| || (i < |a| && a[i] <= b[j]) {
      assert a[..i + 1] == a[..i] + [a[i]];
      r := r + [a[i]];
      i := i + 1;
    } else {
      assert b[..j + 1] == b[..j] + [b[j]];
      r := r + [b[j]];
      j := j + 1;
    }
  }
  assert a[..i] == a && b[..j] == b;
}

method Main() {
  var r := MergeSort([5, 3, 9, 1, 3, 8]);
  print r, "\n";
}
