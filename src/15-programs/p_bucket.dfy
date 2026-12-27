class RateLimiter {
  const capacity: nat          // biggest burst we allow
  const rate: nat              // tokens added per second
  var tokens: nat
  var lastSeen: nat            // clock reading, in seconds

  ghost const start: nat
  ghost var granted: nat       // everything ever handed out

  ghost predicate Valid()
    reads this
  {
    tokens <= capacity && start <= lastSeen &&
    granted + tokens <= capacity + rate * (lastSeen - start)
  }

  constructor (capacity: nat, rate: nat, now: nat)
    ensures Valid() && granted == 0
    ensures this.capacity == capacity && this.rate == rate
    ensures start == now && lastSeen == now
  {
    this.capacity := capacity;
    this.rate := rate;
    tokens := capacity;
    lastSeen := now;
    start := now;
    granted := 0;
  }

  method Allow(now: nat, cost: nat) returns (ok: bool)
    requires Valid() && lastSeen <= now
    modifies this
    ensures Valid() && lastSeen == now
    ensures granted == old(granted) + if ok then cost else 0
    // the promise you would put in the API docs:
    ensures granted <= capacity + rate * (now - start)
  {
    var refill := rate * (now - lastSeen);
    assert rate * (now - start)
        == rate * (lastSeen - start) + refill;
    tokens := if tokens + refill < capacity
              then tokens + refill else capacity;
    lastSeen := now;
    ok := cost <= tokens;
    if ok {
      tokens := tokens - cost;
      granted := granted + cost;
    }
  }
}

method Main() {
  var limiter := new RateLimiter(3, 1, 0);   // burst 3, then 1/s
  var times := [0, 0, 0, 0, 2, 2, 2];
  for i := 0 to |times|
    invariant limiter.Valid()
    invariant limiter.lastSeen == if i == 0 then 0 else times[i - 1]
  {
    var ok := limiter.Allow(times[i], 1);
    print "t=", times[i], if ok then " ok\n" else " wait\n";
  }
}
