method Average(total: int, count: int) returns (avg: int)
  requires count > 0
{
  avg := total / count;
}

method Report(scores: seq<int>) {
  if |scores| == 0 {
    print "nothing to average";
    return;
  }
  var avg := Average(100, |scores|);
  print avg;
}
