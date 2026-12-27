method Arrows(n: int) {
  // One way: every number above 10 is above 5
  assert n > 10 ==> n > 5;

  // Both ways: two names for the same thing
  assert n > 10 <==> n >= 11;
}
