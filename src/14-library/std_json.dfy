module Demo {
  import opened Std.Wrappers
  import Std.JSON.API
  import opened Std.JSON.Values
  import opened Std.Unicode.UnicodeStringsWithUnicodeChar

  method Main() {
    var j := Object([
      ("name", String("Daphne")),
      ("age", Number(Int(7))),
      ("tags", Array([String("tree"), Bool(true), Null]))]);
    var bytes :- expect API.Serialize(j);
    var text :- expect FromUTF8Checked(bytes);
    print text, "\n";

    var back :- expect API.Deserialize(bytes);
    print back == j, "\n";
  }
}
