type Ledger = seq<nat>

function Total(l: Ledger): nat {
  if |l| == 0 then 0 else l[0] + Total(l[1..])
}

lemma TotalAfterUpdate(l: Ledger, i: nat, v: nat)
  requires i < |l|
  ensures Total(l[i := v]) == Total(l) - l[i] + v
{
  if i == 0 {
    assert l[0 := v][1..] == l[1..];
  } else {
    assert l[i := v][1..] == l[1..][i - 1 := v];
    TotalAfterUpdate(l[1..], i - 1, v);
  }
}

//@begin fn
predicate Allowed(l: Ledger, from: nat, to: nat, amount: nat) {
  from < |l| && to < |l| && from != to && amount <= l[from]
}

function Transfer(l: Ledger, from: nat, to: nat, amount: nat): Ledger
  requires Allowed(l, from, to, amount)
{
  l[from := l[from] - amount][to := l[to] + amount]
}

lemma TransferKeepsTotal(l: Ledger, from: nat, to: nat, amount: nat)
  requires Allowed(l, from, to, amount)
  ensures Total(Transfer(l, from, to, amount)) == Total(l)
{
  var step := l[from := l[from] - amount];
  TotalAfterUpdate(l, from, l[from] - amount);
  TotalAfterUpdate(step, to, step[to] + amount);
}
//@end
