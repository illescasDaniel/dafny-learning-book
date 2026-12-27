class Account {
  var balance: nat

  constructor () ensures balance == 0 { balance := 0; }

  method Deposit(amount: nat)
    modifies this
    ensures balance == old(balance) + amount
  {
    balance := balance + amount;
  }

  method Withdraw(amount: nat) returns (ok: bool)
    modifies this
    ensures ok <==> amount <= old(balance)
    ensures balance == old(balance) - if ok then amount else 0
  {
    ok := amount <= balance;
    if ok { balance := balance - amount; }
  }
}
