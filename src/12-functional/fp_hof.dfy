datatype List<T> = Nil | Cons(head: T, tail: List<T>)

function Map<A, B>(f: A -> B, xs: List<A>): List<B> {
  match xs
  case Nil => Nil
  case Cons(x, rest) => Cons(f(x), Map(f, rest))
}

function Filter<A>(keep: A -> bool, xs: List<A>): List<A> {
  match xs
  case Nil => Nil
  case Cons(x, rest) =>
    if keep(x) then Cons(x, Filter(keep, rest))
    else Filter(keep, rest)
}

function FoldRight<A, B>(f: (A, B) -> B, start: B, xs: List<A>): B {
  match xs
  case Nil => start
  case Cons(x, rest) => f(x, FoldRight(f, start, rest))
}

// Two passes over the list equal one pass
lemma MapFusion<A, B, C>(f: A -> B, g: B -> C, xs: List<A>)
  ensures Map(g, Map(f, xs)) == Map(x => g(f(x)), xs)
{
}

// Filtering early or late gives the same result
lemma FilterMap<A, B>(f: A -> B, keep: B -> bool, xs: List<A>)
  ensures Filter(keep, Map(f, xs))
       == Map(f, Filter(x => keep(f(x)), xs))
{
  match xs
  case Nil =>
  case Cons(x, rest) => FilterMap(f, keep, rest);
}

method Main() {
  var xs := Cons(1, Cons(2, Cons(3, Cons(4, Nil))));
  var total := FoldRight((x, sum) => x + sum, 0,
                 Map(x => x * x, Filter(x => x % 2 == 0, xs)));
  print total, "\n";
}
