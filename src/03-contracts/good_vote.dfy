method CanVote(age: nat) returns (ok: bool)
  ensures ok <==> age >= 18
{
  return age >= 18;
}
