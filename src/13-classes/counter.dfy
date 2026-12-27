class Counter {
  var count: nat

  constructor ()
    ensures count == 0
  {
    count := 0;
  }

  method Increment()
    modifies this
    ensures count == old(count) + 1
  {
    count := count + 1;
  }
}

method Main() {
  var c := new Counter();
  c.Increment();
  c.Increment();
  assert c.count == 2;
  print c.count, "\n";
}
