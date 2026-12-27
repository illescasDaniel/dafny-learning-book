function Twice<A>(f: A -> A, x: A): A {
  f(f(x))
}

function Compose<A, B, C>(g: B -> C, f: A -> B): A -> C {
  x => g(f(x))
}

function Add(a: int): int -> int {   // curried: one argument at a time
  b => a + b
}

// `-->` is a function that may have a precondition.
// So the caller has to show that every x is acceptable.
function ApplyAll(f: int --> int, xs: seq<int>): seq<int>
  requires forall x :: x in xs ==> f.requires(x)
{
  if |xs| == 0 then [] else [f(xs[0])] + ApplyAll(f, xs[1..])
}

method Main() {
  var addTen := Add(10);
  print Twice(addTen, 1), "\n";
  print Compose(Add(1), x => x * 2)(5), "\n";

  var invert := x requires x != 0 => 100 / x;
  print ApplyAll(invert, [4, 5, 10]), "\n";
}
