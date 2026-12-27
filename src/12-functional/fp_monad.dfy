datatype Option<T> = None | Some(value: T)

function Bind<A, B>(o: Option<A>, next: A -> Option<B>): Option<B> {
  match o
  case None => None
  case Some(x) => next(x)
}

lemma LeftIdentity<A, B>(x: A, f: A -> Option<B>)
  ensures Bind(Some(x), f) == f(x)
{}

lemma RightIdentity<A>(o: Option<A>)
  ensures Bind(o, x => Some(x)) == o
{}

lemma Associativity<A, B, C>(o: Option<A>, f: A -> Option<B>,
                             g: B -> Option<C>)
  ensures Bind(Bind(o, f), g) == Bind(o, x => Bind(f(x), g))
{}
