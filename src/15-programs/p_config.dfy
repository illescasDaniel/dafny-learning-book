module Config {
  import opened Std.Wrappers
  import Std.Collections.Seq
  import Std.Collections.Map
  import Std.Strings
  import Std.FileIO

  type Port = x: int | 1 <= x <= 65535 witness 80

  datatype Settings = Settings(host: string, port: Port)

  // "key=value" lines; blank lines and # comments are skipped
  function ParseLine(m: map<string, string>, line: string)
    : Result<map<string, string>, string>
  {
    if line == "" || line[0] == '#' then Success(m)
    else
      var kv :- Seq.SplitOnceOption(line, '=')
                  .ToResult("no '=' in: " + line);
      Success(m[kv.0 := kv.1])
  }

  function ParseLines(m: map<string, string>, lines: seq<string>)
    : Result<map<string, string>, string>
    decreases |lines|
  {
    if |lines| == 0 then Success(m)
    else
      var m' :- ParseLine(m, lines[0]);
      ParseLines(m', lines[1..])
  }

  function ParsePort(s: string): (r: Result<Port, string>)
    ensures r.Failure? ==> |r.error| > 0
  {
    if s == "" || exists c | c in s :: !('0' <= c <= '9') then
      Failure("port is not a number: " + s)
    else if |s| > 5 then
      Failure("port has too many digits: " + s)
    else
      assert forall c | c in s :: '0' <= c <= '9';
      var n := Strings.ToNat(s);
      if 1 <= n <= 65535 then Success(n)
      else Failure("port out of range: " + s)
  }

  function Parse(text: string): Result<Settings, string> {
    var m :- ParseLines(map[], Seq.Split(text, '\n'));
    var host :- Map.Get(m, "host").ToResult("missing key: host");
    var port :- Map.Get(m, "port").ToResult("missing key: port");
    var p :- ParsePort(port);
    Success(Settings(host, p))
  }

  method Main(args: seq<string>) {
    if |args| < 2 {
      print "usage: config <file>\n";
      return;
    }
    var text := FileIO.ReadUTF8FromFile(args[1]);
    if text.Failure? {
      print "cannot read file\n";
      return;
    }
    match Parse(text.value)
    case Success(s) =>
      print "will listen on ", s.host, ":", s.port, "\n";
    case Failure(e) =>
      print "bad config: ", e, "\n";
  }
}
