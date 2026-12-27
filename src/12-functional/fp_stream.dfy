codatatype Stream<T> = More(head: T, tail: Stream<T>)

function From(n: int): Stream<int> {
  More(n, From(n + 1))              // never ends, and that's fine
}

function Map<A, B>(f: A -> B, s: Stream<A>): Stream<B> {
  More(f(s.head), Map(f, s.tail))
}

function Take<T>(n: nat, s: Stream<T>): seq<T> {
  if n == 0 then [] else [s.head] + Take(n - 1, s.tail)
}

// A fact about two endless streams
greatest lemma AddOne(n: int)
  ensures Map(x => x + 1, From(n)) == From(n + 1)
{
  AddOne(n + 1);
}

method Main() {
  print Take(6, Map(x => x * x, From(1))), "\n";
}
