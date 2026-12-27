ghost predicate Associative<T(!new)>(op: (T, T) -> T) {
  forall x, y, z :: op(op(x, y), z) == op(x, op(y, z))
}

ghost predicate Unit<T(!new)>(op: (T, T) -> T, e: T) {
  forall x :: op(e, x) == x && op(x, e) == x
}

function Fold<T>(op: (T, T) -> T, e: T, xs: seq<T>): T {
  if |xs| == 0 then e else op(xs[0], Fold(op, e, xs[1..]))
}

// Cut the work anywhere, fold the pieces, combine the answers
lemma FoldSplits<T(!new)>(op: (T, T) -> T, e: T,
                          a: seq<T>, b: seq<T>)
  requires Associative(op) && Unit(op, e)
  ensures Fold(op, e, a + b) == op(Fold(op, e, a), Fold(op, e, b))
{
  if |a| == 0 {
    assert a + b == b;
  } else {
    assert (a + b)[1..] == a[1..] + b;
    FoldSplits(op, e, a[1..], b);
  }
}
