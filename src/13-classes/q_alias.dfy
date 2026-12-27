class Counter { var count: nat }

method Quiz(a: Counter, b: Counter)
  modifies a
  ensures b.count == old(b.count)
{
  a.count := a.count + 1;
}
