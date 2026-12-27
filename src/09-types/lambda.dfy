function Map<A, B>(f: A -> B, s: seq<A>): seq<B> {
  seq(|s|, i requires 0 <= i < |s| => f(s[i]))
}

lemma MapFusion<A, B, C>(f: A -> B, g: B -> C, s: seq<A>)
  ensures Map(g, Map(f, s)) == Map(x => g(f(x)), s)
{
}

method Main() {
  print Map((x: int) => x * 10, [1, 2, 3]), "\n";
}
