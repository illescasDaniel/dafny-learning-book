datatype Option<T> = None | Some(value: T)

function Find(s: seq<int>, x: int): (r: Option<nat>)
  ensures r.Some? ==> r.value < |s| && s[r.value] == x
  ensures r.None? ==> x !in s
{
  if |s| == 0 then None
  else if s[|s| - 1] == x then Some(|s| - 1)
  else Find(s[..|s| - 1], x)
}
