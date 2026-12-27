datatype List<T> = Nil | Cons(head: T, tail: List<T>)

// The comparison happens after the recursive call,
// so every call has to wait on the stack
function Biggest(xs: List<nat>): nat {
  match xs
  case Nil => 0
  case Cons(x, rest) =>
    var m := Biggest(rest);
    if x > m then x else m
}

// Here the recursive call is the last thing to do
function {:tailrecursion} BiggestFrom(best: nat, xs: List<nat>): nat
  // `best` may grow, the list shrinks
  decreases xs
{
  match xs
  case Nil => best
  case Cons(x, rest) =>
    BiggestFrom(if x > best then x else best, rest)
}

lemma SameBiggest(best: nat, xs: List<nat>)
  ensures BiggestFrom(best, xs)
       == if best > Biggest(xs) then best
          else Biggest(xs)
  decreases xs
{
  match xs
  case Nil =>
  case Cons(x, rest) =>
    SameBiggest(if x > best then x else best, rest);
}
