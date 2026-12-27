//@begin swap
method Swap(a: array<int>, i: nat, j: nat)
  requires i < a.Length && j < a.Length
  modifies a
  ensures a[i] == old(a[j])
  ensures a[j] == old(a[i])
  ensures forall k :: 0 <= k < a.Length && k != i && k != j ==> a[k] == old(a[k])
{
  a[i], a[j] := a[j], a[i];
}
//@end

//@begin main
method Main() {
  var a := new int[3];         // three slots
  a[0], a[1], a[2] := 10, 20, 30;
  // or list the contents
  var b := new int[] [7, 8];

  Swap(a, 0, 2);
  assert a[0] == 30 && a[1] == 20 && a[2] == 10;
  assert b[0] == 7;  // Swap can't touch b
  print a[..], "\n";
}
//@end
