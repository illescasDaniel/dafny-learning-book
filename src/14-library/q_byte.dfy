module Demo {
  import opened Std.BoundedInts

  method Quiz(x: uint8) returns (y: uint16) {
    y := x as uint16 + 1;
  }
}
