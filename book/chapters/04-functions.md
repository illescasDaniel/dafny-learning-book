# 4 | Functions and ghosts | Some code describes, some code does, and some exists only while you are proving.

Dafny has two kinds of callable things, and the difference matters.

| | `function` | `method` |
|---|---|---|
| Body | one expression | a list of statements |
| Can change things | never | yes |
| Usable inside contracts | yes | no |
| What callers see | the body and the contract | only the contract |
| Has to finish | always | unless you write `decreases *` |

A function in Dafny is a function in the mathematical sense. The same inputs always give the same output, and nothing else happens. That makes it safe to use in a contract.

@@code fact

Compare this with `Double` in the last chapter. `Test` knows that `Factorial(5)` is 120 without any `ensures`, because Dafny can look inside functions.

## Only functions can appear in a contract

A contract has to describe a value, and a method call is something that happens. So this is refused:

@@fix bad_inspec|fn_inspec

This is why the book so often has a pair: a simple function that says **what** the answer is, and a method that says **how** to get it quickly.

## Predicates: give a rule a name

You met predicates in chapter 3: functions that return a `bool`, so they answer yes or no. A predicate is one of the best tools you have. It turns a rule into a word. Here is the rule for leap years, written once:

@@code leap

Look at how many jobs it does. It makes the contract readable, it decides what happens in the `if`, and you can try it out with `assert`. There's only one copy of the rule, so the contract and the code can't drift apart.

You'll meet predicates all through the book:

- **As a new type:** "a sequence that is sorted" (chapter 9).
- **As values:** combine small rules into bigger ones (chapter 12).
- **As an object's health check:** `Valid()` (chapter 13).
- **As a security policy:** who may read, edit or delete (chapter 15).
- **As a safety property:** two clients never hold the lock at once (chapter 15).

:::tip Naming predicates
Pick names that read well after "if": `Sorted`, `CanEdit`, `NoDoubleBooking`. When a contract has more than two or three conditions, there is probably a predicate waiting to be named.
:::

## How far does Dafny look inside?

Seeing a definition isn't the same as knowing everything that follows from it. With a recursive function, Dafny follows the definition for a step or two, or all the way if the input is a plain number.

@@code fn_unfold

A fact that takes many steps still needs a proof, even though the body is visible:

@@err bad_unfold | True, but it needs induction. Chapter 10 turns this into a lemma.

You can also choose to close the glass box. An `opaque` function keeps its body to itself, and then callers are in the same position as with a method:

@@err bad_hidden | Add `ensures Double(x) == x + x`, or write `reveal Double();` in `Test`. Chapter 11 shows when hiding a body is useful.

## Which one should I write?

- **It calculates something from its inputs:** write a function. You get the easier proofs.
- **It changes an array or object, prints, or reads a file:** it has to be a method.
- **It needs a loop to be fast:** write the function first. Then add a method whose `ensures` says that it gives the same answer, or use `by method`, which comes at the end of this chapter.

## Ghosts

Sometimes you need a value only to explain why the code is right. Mark it `ghost`. The verifier can see it, and the compiler throws it away.

This method tells you whether some eggs fill their boxes exactly. The program only wants a yes or a no. The proof wants more: if the answer is yes, **how many** boxes are there?

@@code eggs

`boxes` is the evidence behind the "yes". Without it, the `ensures` couldn't be written this way, because there would be no number to put in it. In `Main`, the `assert` uses it as a fact.

:::say
returns (ok: bool, ghost boxes: nat) ~~ It gives back `ok`, and `boxes` for the proof only.
ensures ok ==> eggs == boxes * size ~~ If the answer is yes, then the eggs are exactly `boxes` boxes of `size`.
:::

Now look at what Dafny produces when it translates the method to Python (tidied up a little):

```python
def FillsBoxes(eggs, size):
    ok = eggs % size == 0
    return ok
```

The ghost is gone: no variable, no division, no second result. You get the evidence in the proof and pay nothing for it in the program.

@@svg ghost | Both layers exist while Dafny checks your program. Only the lower one is compiled.

Contracts, assertions, invariants and lemmas are always ghost. You can also have ghost variables, ghost parameters, and ghost functions such as `ghost predicate`. Ghost code may look at real values, but real code may never depend on a ghost.

Ghosts really shine when a proof has to remember the past. The rate limiter in chapter 15 has a ghost that counts every request it ever let through. The running program never stores that number, and the proof uses it to show that the limit is never exceeded.

:::tip When do I need `ghost predicate`?
When the condition can't be computed. "There is an integer `k` such that..." ranges over infinitely many values, so no program could check it by trying them all. The verifier can still reason about it. If Dafny complains that a quantifier must be compilable, adding `ghost` is usually the answer.
:::

## Clear to read and fast to run

The obvious definition of the Fibonacci numbers is lovely to read and terribly slow. Dafny lets you keep it as the definition and supply a fast method that computes the same thing:

@@code bymethod

@@out bymethod

With the plain recursion, `Fib(90)` would need several billion billion calls. The version in `by method` needs 90 steps, and Dafny has proved that both give the same answer. Contracts can use the simple one while your program runs the fast one.

The `invariant` line is how that proof works. It is the most important idea in Dafny, and it's next.

@@quiz q_ghost|no|A ghost variable doesn't exist when the program runs, so there would be nothing to print. Dafny rejects it straight away.
