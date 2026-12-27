module Demo {
  import Std.Collections.Map
  import Std.Collections.Set
  import opened Std.Wrappers

  method Main() {
    var prices := map["tea" := 3, "jam" := 4, "rice" := 2];

    print Map.Get(prices, "tea"), " ", Map.Get(prices, "salt"), "\n";
    print Map.Get(prices, "salt").GetOr(0), "\n";       // with a fallback
    print |Map.Remove(prices, "jam")|, " left\n";
    print |Map.Restrict(prices, {"tea"})|, " kept\n";    // keep some keys

    var doubled := Set.Map(x => 2 * x, {1, 2, 3});
    var small := Set.Filter(x => x < 3, {1, 2, 3});
    print |doubled|, " ", |small|, " ", Set.SetRange(0, 4), "\n";
  }
}
