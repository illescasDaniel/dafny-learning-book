predicate Sorted(s: seq<int>) {
  forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j]
}

type SortedSeq = s: seq<int> | Sorted(s)

function Smallest(s: SortedSeq): (m: int)
  requires |s| > 0
  ensures forall x :: x in s ==> m <= x
{
  s[0]     // safe, because s is always sorted
}
