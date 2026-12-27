module {:extern "wall_clock"} WallClock {
  // The body is in Python. Dafny takes this promise on trust.
  method {:extern} {:axiom} Hour() returns (h: int)
    ensures 0 <= h < 24
}

module Greeter {
  import WallClock

  method Greeting() returns (s: string)
    ensures s != ""
  {
    var h := WallClock.Hour();
    s := if h < 12 then "Good morning" else "Hello";
  }

  method {:test} GreetingWorks() {
    var s := Greeting();
    expect s == "Good morning" || s == "Hello";
  }

  // Checks the promise itself, while the program runs
  method {:test} PythonKeepsItsPromise() {
    var h := WallClock.Hour();
    expect 0 <= h < 24, "Hour() is out of range";
  }
}
