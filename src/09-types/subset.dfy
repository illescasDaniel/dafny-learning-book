type Percent = x: int | 0 <= x <= 100

type Age = x: int | 18 <= x <= 120 witness 18

newtype Byte = x: int | 0 <= x < 256

method Main() {
  var battery: Percent := 80;
  // fine: 100 is allowed
  battery := battery + 20;
  var b: Byte := 200;
  print battery, " ", b, "\n";
}
