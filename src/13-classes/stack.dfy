class Stack<T(0)> {
  ghost var contents: seq<T>      // what the user thinks about
  ghost var Repr: set<object>     // every object we own

  var data: array<T>              // what the computer uses
  var size: nat

  ghost predicate Valid()
    reads this, Repr
  {
    this in Repr && data in Repr &&
    size <= data.Length && data.Length > 0 &&
    contents == data[..size]
  }

  constructor ()
    ensures Valid() && fresh(Repr)
    ensures contents == []
  {
    data := new T[4];
    size := 0;
    contents := [];
    new;            // fields are set, now `this` is usable
    Repr := {this, data};
  }

  method Push(x: T)
    requires Valid()
    modifies Repr
    ensures Valid() && fresh(Repr - old(Repr))
    ensures contents == old(contents) + [x]
  {
    if size == data.Length {
      var bigger := new T[2 * data.Length];
      // copy every element in one go
      forall i | 0 <= i < size { bigger[i] := data[i]; }
      data := bigger;
      Repr := Repr + {bigger};
    }
    data[size] := x;
    size := size + 1;
    contents := contents + [x];
  }

  method Pop() returns (x: T)
    requires Valid() && contents != []
    modifies Repr
    ensures Valid() && fresh(Repr - old(Repr))
    ensures x == old(contents[|contents| - 1])
    ensures contents == old(contents[..|contents| - 1])
  {
    size := size - 1;
    x := data[size];
    contents := contents[..size];
  }
}

method Main() {
  var s := new Stack<int>();
  s.Push(1);
  s.Push(2);
  var top := s.Pop();
  assert top == 2 && s.contents == [1];
  print top, "\n";
}
