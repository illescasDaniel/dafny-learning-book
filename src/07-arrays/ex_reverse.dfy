method ReverseInPlace(a: array<int>)
  modifies a
  ensures forall k :: 0 <= k < a.Length ==> a[k] == old(a[a.Length - 1 - k])
{
  var i := 0;
  while i < a.Length / 2
    invariant 0 <= i <= a.Length / 2
    // the outer rim is already flipped
    invariant forall k :: 0 <= k < i ==>
      a[k] == old(a[a.Length - 1 - k]) &&
      a[a.Length - 1 - k] == old(a[k])
    // the middle is untouched
    invariant forall k :: i <= k < a.Length - i ==>
      a[k] == old(a[k])
  {
    var j := a.Length - 1 - i;
    a[i], a[j] := a[j], a[i];
    i := i + 1;
  }
}
