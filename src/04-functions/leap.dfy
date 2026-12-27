predicate LeapYear(y: int) {
  y % 4 == 0 && (y % 100 != 0 || y % 400 == 0)
}

method DaysInYear(y: int) returns (days: int)
  ensures LeapYear(y) <==> days == 366
  ensures days == 365 || days == 366
{
  if LeapYear(y) {        // the rule, used while running
    return 366;
  }
  return 365;
}

method Check() {
  assert LeapYear(2000);  // the rule, tried out
  assert LeapYear(2028);
  assert !LeapYear(2100);
}
