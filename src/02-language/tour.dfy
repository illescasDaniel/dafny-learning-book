method Main() {
  // Variables: `:=` assigns, types are usually inferred
  var apples: int := 3;
  var name := "Daphne";
  var ripe := true;

  // Assign several at once. This is a swap:
  var a, b := 1, 2;
  a, b := b, a;
  assert a == 2 && b == 1;

  // if is a statement...
  if apples > 2 && ripe {
    print name, " has plenty\n";
  } else {
    print name, " needs more\n";
  }

  // ...and also an expression
  var word := if apples == 1 then "apple" else "apples";
  print apples, " ", word, "\n";

  // Counting loops
  for i := 0 to 3 {
    print i, " ";
  }
  print "\n";
}
