datatype Run = Run(ch: char, count: nat)

function Expand(r: Run): string {
  seq(r.count, _ => r.ch)
}

function Decode(runs: seq<Run>): string {
  if |runs| == 0 then ""
  else Expand(runs[0]) + Decode(runs[1..])
}

method Encode(s: string) returns (runs: seq<Run>)
  ensures Decode(runs) == s            // the round trip is lossless
  ensures |runs| <= |s|                // and never longer than the input
{
  runs := [];
  var i := |s|;
  while i > 0                          // walk from right to left
    invariant 0 <= i <= |s|
    invariant Decode(runs) == s[i..]
    invariant |runs| <= |s| - i
  {
    i := i - 1;
    if |runs| > 0 && runs[0].ch == s[i] {
      var bigger := Run(s[i], runs[0].count + 1);
      assert Expand(bigger) == [s[i]] + Expand(runs[0]);
      runs := [bigger] + runs[1..];
    } else {
      assert Expand(Run(s[i], 1)) == [s[i]];
      runs := [Run(s[i], 1)] + runs;
    }
    assert s[i..] == [s[i]] + s[i + 1..];
  }
}

method Main() {
  var runs := Encode("wwwwbbbw");
  for i := 0 to |runs| {
    print [runs[i].ch], runs[i].count, " ";
  }
  print "-> ", Decode(runs), "\n";
}
