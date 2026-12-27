module Demo {
  import Std.Collections.Seq
  import Std.Collections.Map
  import Std.Math
  import Std.Strings

  method Main() {
    var s := [4, 8, 15, 16, 23, 42];

    print Seq.Map(x => x + 1, s), "\n";
    print Seq.Filter(x => x % 2 == 0, s), "\n";
    print Seq.FoldLeft((acc, x) => acc + x, 0, s), "\n";
    print Seq.Reverse(s), "\n";
    print Seq.Max(s), " ", Math.Min(3, 7), "\n";
    print Seq.IndexOfOption(s, 15), "\n";

    var words := Seq.Split("red,green,blue", ',');
    print Seq.Join(words, " + "), "\n";
    print Strings.OfInt(-12) + "!", " ", Strings.ToNat("250") + 5, "\n";

    var stock := map["tea" := 3];
    print Map.Get(stock, "tea"), " ", Map.Get(stock, "jam"), "\n";
  }
}
