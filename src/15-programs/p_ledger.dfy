type Ledger = seq<nat>          // balance in cents, by account number

datatype Outcome = Done(ledger: Ledger) | Refused(why: string)

function Total(l: Ledger): nat {
  if |l| == 0 then 0 else l[0] + Total(l[1..])
}

// Changing one balance changes the total by exactly that much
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

method Transfer(l: Ledger, from: nat, to: nat, amount: nat)
  returns (res: Outcome)
  ensures res.Done? ==> Total(res.ledger) == Total(l)
  ensures res.Done? ==> |res.ledger| == |l|
  ensures res.Done? <==>
    from < |l| && to < |l| && from != to && amount <= l[from]
{
  if from >= |l| || to >= |l| { return Refused("no such account"); }
  if from == to { return Refused("same account"); }
  if amount > l[from] { return Refused("not enough money"); }

  var step := l[from := l[from] - amount];
  TotalAfterUpdate(l, from, l[from] - amount);
  TotalAfterUpdate(step, to, step[to] + amount);
  return Done(step[to := step[to] + amount]);
}

method Main() {
  var bank := [100_00, 20_00, 0];
  var a := Transfer(bank, 0, 2, 30_00);
  print a, "\n";
  var b := Transfer(bank, 1, 0, 50_00);
  print b, "\n";
}
