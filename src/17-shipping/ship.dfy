module Pricing {
  // cents in, cents out; never negative, never above the price
  method Discount(price: nat, percent: nat) returns (total: nat)
    requires percent <= 100
    ensures total <= price
    ensures percent == 0 ==> total == price
  {
    total := price - price * percent / 100;
    assert price * percent <= price * 100;
  }
}
