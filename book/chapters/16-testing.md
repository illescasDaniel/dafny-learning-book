# 16 | Proofs and tests | A proof doesn't replace your tests. It changes what they're for.

Dafny has a test runner of its own, and it handles both unit tests and integration tests. The interesting question is what is left to test once the code has been proved.

@@svg chain | Three gaps where a mistake can hide. A proof closes the middle one completely, and can't see the other two.

- A **proof** shows that the code keeps its contract, for every input.
- A **unit test** or an example shows that the contract says what you meant.
- An **integration test** shows that the things you only assumed, such as files, networks and other people's code, behave the way you think.

## Verified and still wrong

This `Median` is a disgrace. It returns its first argument, whatever that is. And it verifies, because the contract only promises one of the three numbers.

@@code t_unit

@@test t_unit

The proof was happy, and the unit test caught it. The code isn't the real problem here. The **contract** is too weak, and that's the kind of mistake that tests are good at finding once you have proofs.

This trap is mostly about methods. If the lazy version were a **function**, you wouldn't have to run anything to catch it:

@@err bad_lazy | The verifier can see the body, so an `assert` with a known answer works as a unit test that never runs. With a method, `assert` would only tell you what the contract says.

## Writing unit tests

Mark a method with `{:test}` and run `dafny test`. A test takes no arguments, and it fails if an `expect` isn't true.

| | `assert` | `expect` |
|---|---|---|
| Checked | before the program runs | while it runs |
| Covers | every possible input | the values in this run |
| If it's wrong | the program doesn't verify | the test fails, or the program stops |
| Cost when running | none | a small check |

You can add a message after a comma, as in the first test above. To run only some of the tests, filter them by name:

```sh
dafny test --methods-to-test ".*AllEqual" unit.dfy
```

@@quiz q_expect|yes|If `x` isn't positive, the program stops at the `expect`. So on the next line, Dafny knows that `x` must be positive. `expect` checks when the program runs, and the verifier can rely on it afterwards.

## Examples for the contract itself

You can try out a contract without running anything. Write down a few cases where you're certain of the answer, and let the verifier check them. This definition of "sorted" looks fine, until you try a list with a repeated number:

@@fix bad_spec|t_spec

A few lines like these next to every important predicate are worth it. Include at least one case that should be **rejected**, so that you notice a predicate that says yes to everything.

## Integration tests

An integration test uses the real parts together. This one writes a file to the disk and reads it back, accents and emoji included. Dafny can't prove that this works, because it has no way to know what your disk will do.

@@code t_integration

@@test t_integration

A test can return a `Result`, and then `:-` works inside it. If the method returns a `Failure`, the test fails. `()` is the empty tuple, so `Success(())` means "it worked, and there is nothing to report".

## Now let a proof look at the same code

Both tests pass, so is saving and loading safe? Take the disk away and ask whether the round trip works for **every** list of notes:

@@err bad_roundtrip | Dafny can't prove it. In this case it's because the claim is false.

A note that contains a line break comes back as two notes. We can even prove that two different lists produce the same file:

@@code t_collide

Our tests missed it, because nobody thought of a note with a line break in it. This is the clearest picture of how the two fit together. The proof found a hole in the logic, and the test covers the disk that the proof can't see.

## Don't trust the other side

When part of your program is written in another language, Dafny **believes** the contract you give it. It can't look inside.

@@code t_extern

Suppose that somebody writes the Python part like this:

```python
# wall_clock.py
class default__:
    @staticmethod
    def Hour():
        return 24      # breaks the promise
```

```sh
$ dafny test --target:py extern.dfy wall_clock.py
Greeter.GreetingWorks: PASSED
Greeter.PythonKeepsItsPromise: FAILED
  extern.dfy(25,4): Hour() is out of range
```

The first test passes, and the broken promise goes unnoticed. The second one checks the promise directly. Write a test like that for every contract you take on trust.

## So, which one?

Ask yourself what you are worried about.

| Your worry | Best tool |
|---|---|
| Some odd input breaks it | proof |
| Off-by-one errors, bad indexes, overflow | proof |
| A rule gets broken after some unlucky order of events | proof about a model, like the lock in chapter 15 |
| The contract doesn't say what I meant | examples and unit tests |
| Files, databases, networks, clocks | integration tests |
| Code in another language | integration tests, one for each promise |
| It's too slow | measuring it |
| It confuses people | watching someone use it |

Proofs cost effort, so spend it where a mistake would hurt. For a script that you'll use once, a quick test is plenty, or none at all.

:::tip A plan that works
1. Put the rules of your program in pure functions, and **prove** them.
2. Try the main contracts on a handful of **examples**.
3. Keep the code that talks to the outside world thin, and cover it with **integration tests**.
4. Add one or two **end-to-end tests** that run the whole thing the way a user would.

You end up with far fewer tests, because you no longer need twenty of them for twenty odd inputs.
:::

## Two more tools

`dafny test --coverage-report coverage` writes a report that shows which lines your tests reached. `dafny generate-tests Block file.dfy` tries to write tests that reach every branch, starting from a method marked `{:testEntry}`. It's experimental, and it only produces the calls. Deciding what the answers should be is up to you.

@@ex Fix the contract|Strengthen the contract of `Median` until the lazy version, `m := a`, is rejected. Think about how many of the three numbers have to be on each side of the answer.|ex_median
