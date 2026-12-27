module Exercise {
  import opened Std.Wrappers
  import Std.Collections.Seq
  import Std.Strings

  function ParseNat(s: string): Result<int, string> {
    if s != "" && forall c | c in s :: '0' <= c <= '9'
    then Success(Strings.ToNat(s))
    else Failure("not a number: '" + s + "'")
  }

  function SumCsv(line: string): Result<int, string> {
    var numbers :- Seq.MapWithResult(ParseNat, Seq.Split(line, ','));
    Success(Seq.FoldLeft((a, b) => a + b, 0, numbers))
  }

  method Main() {
    var total :- expect SumCsv("10,20,12");
    print total, "\n";
    var oops := SumCsv("10,x");
    if oops.Failure? { print oops.error, "\n"; }
  }
}
