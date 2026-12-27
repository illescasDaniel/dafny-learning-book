function Both<A>(p: A -> bool, q: A -> bool): A -> bool {
  x => p(x) && q(x)
}

function Either<A>(p: A -> bool, q: A -> bool): A -> bool {
  x => p(x) || q(x)
}

function Not<A>(p: A -> bool): A -> bool {
  x => !p(x)
}

function Keep<A>(p: A -> bool, xs: seq<A>): seq<A> {
  if |xs| == 0 then []
  else if p(xs[0]) then [xs[0]] + Keep(p, xs[1..])
  else Keep(p, xs[1..])
}

// Two filters in a row equal one combined filter
lemma KeepTwice<A>(p: A -> bool, q: A -> bool, xs: seq<A>)
  ensures Keep(p, Keep(q, xs))
       == Keep(Both(p, q), xs)
{
  if |xs| > 0 {
    KeepTwice(p, q, xs[1..]);
    if q(xs[0]) {
      var rest := Keep(q, xs[1..]);
      assert ([xs[0]] + rest)[1..] == rest;
    }
  }
}

method Main() {
  var even := x => x % 2 == 0;
  var big := x => x > 10;
  var nums := [4, 11, 12, 7, 20];
  print Keep(Both(even, big), nums), "\n";
  print Keep(Either(Not(even), big), nums), "\n";
}
