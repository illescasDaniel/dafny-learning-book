datatype Booking = Booking(start: nat, end: nat, who: string)

predicate Clash(a: Booking, b: Booking) {
  a.start < b.end && b.start < a.end
}

predicate NoDoubleBooking(day: seq<Booking>) {
  forall i, j :: 0 <= i < j < |day| ==> !Clash(day[i], day[j])
}

method Book(day: seq<Booking>, b: Booking)
  returns (ok: bool, newDay: seq<Booking>)
  requires NoDoubleBooking(day)
  requires b.start < b.end
  ensures NoDoubleBooking(newDay)
  // we say no only when there is a real clash
  ensures ok <==> forall x :: x in day ==> !Clash(x, b)
  ensures newDay == if ok then day + [b] else day
{
  for i := 0 to |day|
    invariant forall k :: 0 <= k < i ==> !Clash(day[k], b)
  {
    if Clash(day[i], b) {
      return false, day;
    }
  }
  return true, day + [b];
}

method Main() {
  var day: seq<Booking> := [];
  var wishes := [Booking(9, 10, "Ana"), Booking(11, 13, "Leo"),
                 Booking(12, 14, "Zoe"), Booking(10, 11, "Max")];
  for i := 0 to |wishes|
    invariant NoDoubleBooking(day)
  {
    var ok;
    ok, day := Book(day, wishes[i]);
    print wishes[i].who, if ok then ": booked\n" else ": clash\n";
  }
}
