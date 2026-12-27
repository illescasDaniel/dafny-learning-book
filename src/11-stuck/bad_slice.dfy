method Total(s: seq<int>) returns (t: multiset<int>)
  ensures t == multiset(s)
{
  t := multiset{};
  for i := 0 to |s|
    invariant t == multiset(s[..i])
  {
    t := t + multiset{s[i]};
  }
}
