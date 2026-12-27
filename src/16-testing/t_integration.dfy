module Notes {
  import opened Std.Wrappers
  import Std.FileIO
  import Std.Collections.Seq

  function Encode(lines: seq<string>): string {
    Seq.Join(lines, "\n")
  }

  function Decode(text: string): seq<string> {
    Seq.Split(text, '\n')
  }

  method Save(path: string, lines: seq<string>)
    returns (r: Outcome<string>)
  {
    r := FileIO.WriteUTF8ToFile(path, Encode(lines));
  }

  method Load(path: string) returns (r: Result<seq<string>, string>) {
    var text :- FileIO.ReadUTF8FromFile(path);
    return Success(Decode(text));
  }
}

module NotesTest {
  import opened Std.Wrappers
  import Notes

  // Goes through the real disk, and through accents and emoji
  method {:test} SaveThenLoad() returns (r: Result<(), string>) {
    var lines := ["milk", "piñata", "☕ beans"];
    var saved := Notes.Save("notes-test.txt", lines);
    expect saved.Pass?, "could not save";
    var back :- Notes.Load("notes-test.txt");
    expect back == lines, "the notes changed on the way";
    return Success(());
  }

  method {:test} MissingFileIsAFailure() {
    var r := Notes.Load("no-such-file.txt");
    expect r.Failure?;
  }
}
