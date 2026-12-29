predicate AllPositive(s: seq<int>) {
  forall x <- s :: x > 0
}

predicate HasZero(s: seq<int>) {
  exists x <- s :: x == 0
}

// Two at a time: no value is more than 1 above another
predicate AlmostEqual(s: seq<int>) {
  forall a <- s, b <- s :: a <= b + 1
}

// The short form and the long form mean the same
lemma SameThing(s: seq<int>)
  ensures AllPositive(s) <==> forall x :: x in s ==> x > 0
  ensures HasZero(s) <==> exists x :: x in s && x == 0
{
}

method Check() {
  assert AllPositive([3, 1, 2]);
  assert AlmostEqual([334, 333, 333]);
}
