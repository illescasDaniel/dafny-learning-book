module Demo {
  import opened Std.Concurrent
  import opened Std.Wrappers

  method Main() {
    // The rule says what every entry must satisfy: here, no negative stock
    var stock := new MutableMap<string, int>((item, count) => count >= 0);
    stock.Put("tea", 3);
    stock.Put("jam", 0);
    stock.Put("tea", 5);            // replaces the 3

    var tea := stock.Get("tea");
    if tea.Some? {
      assert tea.value >= 0;        // known from the rule
      print "tea: ", tea.value, "\n";
    }
    var n := stock.Size();
    print n, " kinds of item\n";
  }
}
