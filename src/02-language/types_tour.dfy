method Main() {
  var name: string := "Dafny";
  var first: char := name[0];
  print name + "!", " starts with ", first, " and has ", |name|, " letters\n";

  var primes: seq<int> := [2, 3, 5, 7];            // a list
  var seen: set<int> := {1, 2, 3};                 // no order, no repeats
  var ages: map<string, int> := map["Ana" := 31];  // a dictionary
  var pair: (int, string) := (1, "one");           // a tuple

  print primes[0], " ", 2 in seen, " ", ages["Ana"], " ", pair.1, "\n";
}
