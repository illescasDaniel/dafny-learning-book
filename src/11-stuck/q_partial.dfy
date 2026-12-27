lemma Quiz(s: seq<int>)
  requires |s| > 0
  ensures s[..1] + s[1..] == s
{
}
