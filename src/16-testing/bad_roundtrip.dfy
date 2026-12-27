module Notes {
  import Std.Collections.Seq

  function Encode(lines: seq<string>): string {
    Seq.Join(lines, "\n")
  }

  function Decode(text: string): seq<string> {
    Seq.Split(text, '\n')
  }

  lemma RoundTrip(lines: seq<string>)
    ensures Decode(Encode(lines)) == lines
  {
  }
}
