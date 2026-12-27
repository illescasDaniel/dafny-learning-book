function Reverse<T>(s: seq<T>): seq<T> {
  if |s| == 0 then [] else Reverse(s[1..]) + [s[0]]
}

lemma ReverseConcat<T>(s: seq<T>, t: seq<T>)
  ensures Reverse(s + t) == Reverse(t) + Reverse(s)
{
  if |s| == 0 {
    assert s + t == t;
  } else {
    assert (s + t)[1..] == s[1..] + t;
    ReverseConcat(s[1..], t);
  }
}

lemma ReverseTwice<T>(s: seq<T>)
  ensures Reverse(Reverse(s)) == s
{
  if |s| > 0 {
    calc {
      Reverse(Reverse(s));
      Reverse(Reverse(s[1..]) + [s[0]]);
      { ReverseConcat(Reverse(s[1..]), [s[0]]); }
      Reverse([s[0]]) + Reverse(Reverse(s[1..]));
      { ReverseTwice(s[1..]); }
      [s[0]] + s[1..];
      s;
    }
  }
}
