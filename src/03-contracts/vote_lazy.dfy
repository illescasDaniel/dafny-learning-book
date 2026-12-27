method CanVote(age: nat) returns (ok: bool)
  ensures ok ==> age >= 18
{
  return false;  // nobody may vote!
}
