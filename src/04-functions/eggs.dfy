method FillsBoxes(eggs: nat, size: nat) returns (ok: bool, ghost boxes: nat)
  requires size > 0
  ensures ok ==> eggs == boxes * size
{
  ok := eggs % size == 0;
  boxes := eggs / size;  // only for the proof
}

method Main() {
  var ok, boxes := FillsBoxes(24, 6);  // boxes is a ghost here too
  if ok {
    assert 24 == boxes * 6;
    print "No box is left half empty\n";
  }
}
