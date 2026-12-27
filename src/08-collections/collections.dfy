method Collections() {
  // seq: ordered, repeats allowed
  var s := [10, 20, 30, 40];
  assert |s| == 4 && s[1] == 20;
  assert s[1..3] == [20, 30];          // slice, end excluded
  assert s[..2] + s[2..] == s;         // split and glue
  assert s[0 := 99] == [99, 20, 30, 40]; // copy with one change
  assert s[0] == 10;                   // the original is intact

  // set: no order, no repeats
  var t := {1, 2, 3};
  assert 2 in t && 7 !in t;
  assert t + {3, 4} == {1, 2, 3, 4};   // union
  assert t * {2, 9} == {2};            // intersection
  assert t - {1} == {2, 3};            // difference
  assert {1, 2} <= t;                  // subset

  // multiset: no order, but it counts
  var m := multiset("banana");
  assert m['a'] == 3 && m['n'] == 2 && m['z'] == 0;

  // map: keys to values
  var ages := map["Ana" := 31, "Leo" := 8];
  assert ages["Leo"] == 8 && "Zoe" !in ages;
  var older := ages["Leo" := 9];       // new map, updated
  assert older["Leo"] == 9 && ages["Leo"] == 8;
  assert ages.Keys == {"Ana", "Leo"};
}
