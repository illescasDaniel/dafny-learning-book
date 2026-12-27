datatype Shape =
  | Circle(radius: real)
  | Rect(width: real, height: real)
  | Dot

function Area(s: Shape): real {
  match s
  case Circle(r) => 3.14159 * r * r
  case Rect(w, h) => w * h
  case Dot => 0.0
}

method Main() {
  var door := Rect(0.9, 2.1);
  assert door.Rect?;                    // which case is it?
  assert door.height == 2.1;            // field access
  var wide := door.(width := 1.2);      // copy with a change
  print Area(wide), "\n";
}
