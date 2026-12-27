datatype Tree = Leaf | Node(left: Tree, key: int, right: Tree)

// The meaning of a tree: the set of keys inside it
function Keys(t: Tree): set<int> {
  match t
  case Leaf => {}
  case Node(l, k, r) => Keys(l) + {k} + Keys(r)
}

predicate Ordered(t: Tree) {
  match t
  case Leaf => true
  case Node(l, k, r) =>
    Ordered(l) && Ordered(r) &&
    (forall x :: x in Keys(l) ==> x < k) &&
    (forall x :: x in Keys(r) ==> x > k)
}

function Insert(t: Tree, x: int): (t': Tree)
  requires Ordered(t)
  ensures Ordered(t')
  ensures Keys(t') == Keys(t) + {x}
{
  match t
  case Leaf => Node(Leaf, x, Leaf)
  case Node(l, k, r) =>
    if x < k then Node(Insert(l, x), k, r)
    else if x > k then Node(l, k, Insert(r, x))
    else t
}

function Has(t: Tree, x: int): (found: bool)
  requires Ordered(t)
  ensures found <==> x in Keys(t)
{
  match t
  case Leaf => false
  case Node(l, k, r) =>
    if x < k then Has(l, x)
    else if x > k then Has(r, x)
    else true
}

method Main() {
  var before := Insert(Insert(Insert(Leaf, 5), 3), 8);
  var after := Insert(before, 7);
  print Has(before, 7), " ", Has(after, 7), "\n";
}
