function Call(f: int ~> int, x: int): int
  requires f.requires(x)    // f accepts x
  reads f.reads(x)          // we look at whatever f looks at
{
  f(x)
}

method Main() {
  var prices := new int[] [10, 20, 30];

  // Its answer depends on what is in the array right now
  var priceOf: int ~> int :=
    i requires 0 <= i < prices.Length reads prices => prices[i];

  assert Call(priceOf, 1) == 20;
  prices[1] := 99;
  assert Call(priceOf, 1) == 99;    // same function, same input, new answer
  print Call(priceOf, 1), "\n";
}
