module Temperature {
  export
    provides Celsius, FromInt, ToInt, Warmer

  type Celsius = x: int | x >= -273 witness 0

  function FromInt(x: int): Celsius
    requires x >= -273
  { x }

  function ToInt(c: Celsius): int { c }

  function Warmer(c: Celsius): (r: Celsius)
    ensures ToInt(r) == ToInt(c) + 1
  { c + 1 }
}

module App {
  import T = Temperature

  method Main() {
    var c := T.FromInt(20);
    var d := T.Warmer(c);
    assert T.ToInt(d) == T.ToInt(c) + 1;
    print T.ToInt(d), "\n";
  }
}
