type Client = nat
datatype State = State(free: bool, holders: set<Client>)

// How the system may start, and how it may move
predicate Init(s: State) {
  s.free && s.holders == {}
}

predicate Acquire(s: State, s': State, c: Client) {
  s.free && s' == State(false, s.holders + {c})
}

predicate Release(s: State, s': State, c: Client) {
  c in s.holders && s' == State(true, s.holders - {c})
}

ghost predicate Next(s: State, s': State) {
  exists c :: Acquire(s, s', c) || Release(s, s', c)
}

// What we care about: never two holders at once
ghost predicate Safe(s: State) {
  forall a, b :: a in s.holders && b in s.holders ==> a == b
}

// A stronger fact that every step preserves
ghost predicate Inv(s: State) {
  Safe(s) && (s.free ==> s.holders == {})
}

lemma InvIsPreserved(s: State, s': State)
  requires Inv(s) && Next(s, s')
  ensures Inv(s')
{
}

// So every state of every possible run is safe
lemma AlwaysSafe(run: seq<State>, n: nat)
  requires n < |run|
  requires Init(run[0])
  requires forall i :: 0 <= i < |run| - 1 ==> Next(run[i], run[i + 1])
  ensures Inv(run[n])
{
  if n > 0 {
    AlwaysSafe(run, n - 1);
    InvIsPreserved(run[n - 1], run[n]);
  }
}
