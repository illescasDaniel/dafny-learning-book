# 17 | Shipping it | Other languages, packaging, and an honest list of what a proof does not cover.

## Calling verified code from Python

Write the critical part in Dafny:

@@code ship

Then build it for the language you use. The targets are `cs`, `java`, `js`, `go` and `py`, and C++ is experimental.

```sh
dafny build --target:py ship.dfy
```

That creates a folder called `ship-py` with ordinary Python in it, including the small runtime it needs. From inside that folder:

```python
import module_
from Pricing import default__ as Pricing

print(Pricing.Discount(2000, 25))    # 1500
print(Pricing.Discount(2000, 150))   # -1000   (!)
```

Look at the last line. The contract requires a percentage of at most 100, and Python knows nothing about contracts. **The proof stops at the border.**

:::warn Guard the border
Give code from outside an entrance that requires nothing, checks its input when it runs, and returns a `Result`. Inside, everything is proved. The config reader in chapter 15 is built that way.
:::

To test the finished package the way its users will call it, write ordinary Python tests:

```python
import module_
from Pricing import default__ as Pricing

def test_quarter_off():
    assert Pricing.Discount(2000, 25) == 1500

def test_nothing_off():
    assert Pricing.Discount(2000, 0) == 2000
```

Two are enough here. They check that the build and the wiring work, and the proof has already dealt with the arithmetic.

## What you are still trusting

- **Your specification.** Dafny proves what you wrote, even if you meant something else. Have people review the contracts first.
- **Anything you assumed.** `assume` and `{:axiom}` are taken on trust. `dafny audit` lists them all, so run it before a release. Below is what it says about an unproved lemma called `TrustMe`.
- **The tools.** The verifier, Z3, the translator and the other language's compiler could have bugs of their own.
- **The outside world.** Disks fill up and networks fail.
- **Speed and memory.** Dafny proves that a loop ends, and says nothing about how soon.

```sh
$ dafny audit risky.dfy
risky.dfy(1,15): Warning: TrustMe: Declaration has explicit
  `{:axiom}` attribute. Possible mitigation: Provide a proof or test.
```

## Where to start in a real project

Look for something small, critical and hard to test: permission checks, money, parsers, state machines, anything with tricky indexes. Put that in Dafny, and leave the rest of your system as it is.

A sensible order of work:

1. Write the types and the contracts, with empty bodies, and talk them through with someone.
2. Write the simplest code that verifies.
3. Make it faster, and let the contracts catch you if you slip.
