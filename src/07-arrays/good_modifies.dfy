method Zero(a: array<int>)
  requires a.Length > 0
  modifies a
{
  a[0] := 0;
}
