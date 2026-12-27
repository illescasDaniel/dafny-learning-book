method Main() {
  // A sequence is a value. "Changing" it makes a new one.
  var s: seq<int> := [10, 20, 30];
  var t := s[1 := 99];
  assert s[1] == 20 && t[1] == 99;

  // An array is a place in memory.
  var a: array<int> := new int[3];   // 3 slots, contents unknown
  a[0], a[1], a[2] := 10, 20, 30;
  var b := a;                        // a second name for the SAME array
  b[1] := 99;
  assert a[1] == 99;                 // a sees the change

  // Two more ways to create one
  var c := new int[] [7, 8, 9];      // list the contents
  var d := new int[4](i => i * i);   // give a rule: 0, 1, 4, 9
  assert c.Length == 3 && d[3] == 9;

  // From array to sequence: a snapshot
  var frozen: seq<int> := a[..];
  a[0] := 0;
  assert frozen[0] == 10;            // the snapshot stays as it was

  print a[..], " ", frozen, " ", d[..], "\n";
}
