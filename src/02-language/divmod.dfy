method DivMod(a: nat, b: nat) returns (q: nat, r: nat)
  requires b > 0
  ensures a == q * b + r
  ensures r < b
{
  q := a / b;
  r := a % b;
}

method Main() {
  var q, r := DivMod(17, 5);
  print "17 = ", q, " * 5 + ", r, "\n";
}
