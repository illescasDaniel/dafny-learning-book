datatype List<T> = Nil | Cons(head: T, tail: List<T>)

function Map<A, B>(f: A -> B, xs: List<A>): List<B> {
  match xs
  case Nil => Nil
  case Cons(x, rest) => Cons(f(x), Map(f, rest))
}

function FoldRight<A, B>(f: (A, B) -> B, start: B, xs: List<A>): B {
  match xs
  case Nil => start
  case Cons(x, rest) => f(x, FoldRight(f, start, rest))
}

lemma MapIsAFold<A, B>(f: A -> B, xs: List<A>)
  ensures Map(f, xs)
       == FoldRight((x, done) => Cons(f(x), done), Nil, xs)
{
}
