module Demo {
  import opened Std.BoundedInts

  method AddBytes(a: uint8, b: uint8) returns (sum: uint8)
  {
    sum := a + b;
  }
}
