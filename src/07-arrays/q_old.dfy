method Quiz(a: array<int>)
  requires a.Length > 0
  modifies a
  ensures a[0] > a[0]
{
  a[0] := a[0] + 1;
}
