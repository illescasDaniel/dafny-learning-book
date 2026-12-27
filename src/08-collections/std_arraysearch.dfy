module Demo {
  import Std.Collections.Array
  import opened Std.Wrappers

  method Main() {
    var a := new int[] [2, 3, 5, 8, 13];
    var where := Array.BinarySearch(a, 8, (x, y) => x < y);
    print where, "\n";
  }
}
