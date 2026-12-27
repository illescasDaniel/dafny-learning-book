function Reverse<T>(s: seq<T>): seq<T> {
  if |s| == 0 then [] else Reverse(s[1..]) + [s[0]]
}

lemma ReverseTwice<T>(s: seq<T>)
  ensures Reverse(Reverse(s)) == s
{
}
