method Median(a: int, b: int, c: int) returns (m: int)
  ensures m == a || m == b || m == c
{
  m := a;       // keeps the contract, and is still wrong
}

method {:test} MedianInOrder() {
  var m := Median(1, 2, 3);
  expect m == 2, "median of 1, 2, 3 should be 2";
}

method {:test} MedianAllEqual() {
  var m := Median(4, 4, 4);
  expect m == 4;
}
