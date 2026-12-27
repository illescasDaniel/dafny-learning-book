module Demo {
  import opened Std.Wrappers

  function Half(n: int): Result<int, string> {
    if n % 2 == 0 then Success(n / 2)
    else Failure("odd number")
  }

  method Quarter(n: int) returns (r: Result<int, string>)
    ensures r.Success? ==> r.value * 4 == n
  {
    var h :- Half(n);     // a Failure returns from here at once
    var q :- Half(h);
    return Success(q);
  }

  method Main() {
    var r := Quarter(6);
    match r {
      case Success(q) => print "a quarter is ", q, "\n";
      case Failure(why) => print "sorry: ", why, "\n";
    }
    var x :- expect Half(10);    // or: crash loudly on Failure
    print x, "\n";
  }
}
