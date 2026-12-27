function Reverse<T>(s: seq<T>): seq<T> {
  if |s| == 0 then [] else Reverse(s[1..]) + [s[0]]
}

lemma ReverseLength<T>(s: seq<T>)
  ensures |Reverse(s)| == |s|
{
  if |s| > 0 {
    ReverseLength(s[1..]);
  }
}
