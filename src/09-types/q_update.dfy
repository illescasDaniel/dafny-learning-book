datatype Pair = Pair(x: int, y: int)

method Quiz() {
  var p := Pair(1, 2);
  var q := p.(x := 9);
  assert p.x == 1 && q.y == 2;
}
