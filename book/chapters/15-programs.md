# 15 | Nine useful programs | Small enough to read in one sitting, and close to things you might really need.

Each one starts with its promise in plain words. Cover the code and think about how you would write that promise as `ensures`. That is the skill you are building.

## 1. Merge sort

**The promise.** The result is in order, and it contains exactly the same elements.

@@svg sort | Split in half, sort each half, then merge by always taking the smaller front element.

@@code p_sort

@@out p_sort

**What to notice.** The two `forall` invariants in `Merge` say that everything still waiting is at least as big as everything already placed. That is the reason why adding the next element keeps the result sorted. Leave out the `multiset` promise, and a method that always returns `[]` would count as a perfect sort.

**Make it yours.** Sort bookings by start time. Or call `Seq.MergeSortBy` from the library, which takes the ordering as an argument.

## 2. Lossless compression

**The promise.** Whatever you compress, decompressing gives you back exactly the original.

@@svg rle | Run-length encoding stores each letter once, with a count.

@@code p_rle

@@out p_rle

**What to notice.** `Decode` is a function, so it can be used in the contract of `Encode`. This is the round-trip pattern, and it suits anything that comes in pairs: save and load, encrypt and decrypt, serialize and parse. Walking from right to left makes the invariant simple, because `Decode` peels off its first run.

**Make it yours.** Prove that neighbouring runs never have the same letter.

## 3. A bank that can't lose a cent

**The promise.** A transfer moves money and never creates or destroys it. It is refused in exactly the cases we list, and in no others.

@@svg ledger | The bars change. The total underneath doesn't.

@@code p_ledger

@@out p_ledger

**What to notice.** `<==>` is a strong promise. With `==>` alone, a bank that refuses everything would pass. The lemma describes the effect of one change on the total, and the method uses it twice.

@@fn fn_ledger#fn | The rule for when a transfer is allowed becomes a predicate, and the promise about the total becomes a lemma of its own. `Transfer` needs no `ensures`, because its body says it all. You call the lemma wherever you need the fact. This version uses `Ledger`, `Total` and `TotalAfterUpdate` from above. A caller has to check `Allowed` first, whereas the method gives a reason when it refuses.

**Make it yours.** Add a fee that goes to account 0, and prove that the total still stays the same.

## 4. A rate limiter

**The promise.** At any moment, the total let through since the start is at most `capacity + rate × seconds`.

@@svg bucket | The run below. The stepped line is what was allowed. It can touch the limit but never cross it.

@@code p_bucket

@@out p_bucket

**What to notice.** `granted` is a ghost. The running program never counts how much it has handed out, and yet we have proved a limit on it. That is what ghost state is for: it lets you talk about history without paying to store it.

**Make it yours.** Add a method `WaitTime(cost)` that says how many seconds to wait until a request would be let through. What does it have to require?

## 5. A meeting room without double bookings

**The promise.** No two bookings overlap. A request is refused only if there is a real clash.

@@svg rooms | Zoe wants 12 to 14, which clashes with Leo. Max fits exactly between the others.

@@code p_rooms

@@out p_rooms

**What to notice.** `Clash` is one line, and it handles every way in which two intervals can overlap. A booking that ends at 10 doesn't clash with one that starts at 10, and now that rule is written down where everyone can read it.

**Make it yours.** Add a `Cancel` method. What should it promise about the other bookings?

## 6. A compiler you can trust

**The promise.** The optimizer never changes what an expression means, and the compiled code always computes the same answer as the original.

@@svg compiler | Two routes from an expression to a number. The proof says that they always agree.

First, a tiny language of numbers, variables, additions and multiplications, with its meaning written as a function:

@@code p_compiler#expr

The optimizer simplifies `x * 1`, `x + 0` and sums of plain numbers. The proof that it's safe has an empty body.

@@code p_compiler#opt

Next, a small stack machine and a compiler for it:

@@code p_compiler#vm

And the theorem. It needs one helper: running two pieces of code glued together is the same as running one after the other.

@@code p_compiler#correct

@@code p_compiler#main

@@out p_compiler

**What to notice.** `CompilerIsCorrect` talks about **any** stack `st`, not just an empty one. That sounds harder to prove, but it's what makes the induction work, because the second operand is compiled when the first result is already on the stack. When an induction gets stuck, try proving something more general.

The two lemmas call each other, so Dafny needs to know that this ends. `decreases e, 1` and `decreases e, 0` say that `CompilerIsCorrect` may call `TwoThenOp` with the same `e`, and that going back again needs a smaller one.

**Make it yours.** Add subtraction. Dafny will point to every `match` that needs a new case.

## 7. A lock, and every possible run of it

**The promise.** Whatever happens, and in whatever order, two clients never hold the lock at once.

@@svg lock | The two moves that the system can make.

@@code p_lock

**What to notice.** Nothing here is meant to be run. It's a model of a design, and the proof covers every possible sequence of events, however long. The same recipe is used on real distributed systems: describe the starting state, describe the steps, find an invariant that every step keeps. If you have used TLA+, you will feel at home.

**Make it yours.** Let the lock be shared by several readers or held by one writer.

## 8. A config file reader

**The promise.** Any text at all gives either valid settings or an error message. A port that comes out is always between 1 and 65535.

@@svg config | Each step can bail out with a message. `:-` does the wiring.

This is a complete command-line tool that uses the standard library:

@@code p_config

Here, `good.conf` contains the lines `host=localhost` and `port=8080`, and `bad.conf` asks for port 99999.

```sh
$ dafny run --standard-libraries config.dfy -- good.conf
will listen on localhost:8080

$ dafny run --standard-libraries config.dfy -- bad.conf
bad config: port out of range: 99999
```

`SplitOnceOption` returns a pair, which Dafny calls a tuple. `kv.0` is its first part and `kv.1` the second.

**What to notice.** The type `Port` carries the promise, so `Settings` can't hold a bad port anywhere in the program. `Strings.ToNat` has a precondition that all characters are digits, so Dafny wouldn't let us call it before we checked. Validation can't be forgotten.

**Make it yours.** Reject duplicate keys, or add an optional `timeout` with a default, using `GetOr`.

## 9. A permission policy

**The promise.** Suspended users can do nothing. Locked documents can only be edited by an admin. And anyone who may delete a document may also edit and read it.

@@svg policy | Anyone in an inner box is also in the boxes around it. Dafny proves that this holds for every user and every document.

@@code p_policy

@@out p_policy

**What to notice.** The policy is just a few predicates, and people who don't program can nearly read them. The lemmas then ask questions about the policy **as a whole**. Their bodies are empty, so asking costs you nothing. Delete one `!u.suspended` line and see what happens: `SuspendedMeansOut` is rejected at once. The same predicate also runs in `Delete`, so the rules you proved are the rules you ship.

The authorization engine from chapter 1 is a very large relative of this program.

**Make it yours.** Add a `Guest` role that can read public documents only, and prove it.
