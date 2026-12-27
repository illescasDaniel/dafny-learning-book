method Main() {
  var squares := seq(6, i => i * i);
  print squares, "\n";

  var evens := set x | 0 <= x < 10 && x % 2 == 0;
  print |evens|, " even numbers\n";

  var cubes := map x | 1 <= x <= 3 :: x * x * x;
  print cubes[3], "\n";

  // "pick any x such that ..."
  assert 8 in evens;            // show that one exists
  var x :| x in evens && x > 6;
  assert x == 8;
  print x, "\n";
}
