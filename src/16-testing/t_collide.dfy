module Notes {
  import Std.Collections.Seq

  function Encode(lines: seq<string>): string {
    Seq.Join(lines, "\n")
  }

  // Two different lists, one and the same file
  lemma TwoListsOneFile()
    ensures ["a\nb"] != ["a", "b"]
    ensures Encode(["a\nb"]) == Encode(["a", "b"])
  {
    assert |["a\nb"]| != |["a", "b"]|;
  }
}
