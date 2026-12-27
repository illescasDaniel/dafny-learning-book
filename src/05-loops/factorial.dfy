function Factorial(n: nat): nat {
  if n == 0 then 1 else n * Factorial(n - 1)
}

method Main() {
  print Factorial(20), "\n";
  var big := Factorial(5_000);   // 5,000 levels deep, no problem
  print big % 1_000_003, "\n";
}
