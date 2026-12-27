module Demo {
  import opened Std.BoundedInts

  // int is mathematical; uint8 is one real machine byte
  method AddBytes(a: uint8, b: uint8) returns (sum: uint8)
    requires a as int + b as int < TWO_TO_THE_8
    ensures sum as int == a as int + b as int
  {
    sum := a + b;
  }

  method Main() {
    var s := AddBytes(200, 55);
    print s, "\n";
  }
}
