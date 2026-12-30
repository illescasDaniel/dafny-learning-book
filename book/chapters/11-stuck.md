# 11 | When the proof gets stuck | A red line means "I can't see why". Here is how to find out what it's missing.

An error doesn't always mean that your code is wrong. There are three possibilities:

1. The **code** is wrong.
2. The **contract** is wrong, or too weak.
3. Both are fine, and Dafny needs a **hint**.

@@svg stuck | Work out which of the three you have before you change anything.

If the problem involves a call, check what is being called. For a **method** or a **lemma**, Dafny knows only the `ensures`, so that's the place to look. For a **function**, it knows the body too. Then ask whether the function is recursive and needs a lemma, or `opaque` and needs a `reveal`.

Can't think of an input? `dafny verify --extract-counterexample` asks Dafny to suggest one. The feature is still experimental, so treat the answer as a clue.

## Track down the gap

Think of `assert` as a print statement for proofs.

1. Copy the failing condition into an `assert` just above the failing line. The error moves there.
2. Move the `assert` up, one statement at a time. Adjust it for each line you pass.
3. The place where it turns from red to green is where the knowledge goes missing. That is the step to explain.

To find out whether a missing fact would solve your problem, write `assume` in front of it for a moment. Read `assume P;` as "pretend for a moment that `P` is true". If everything turns green, prove that fact. If not, look somewhere else.

@@err bad_assume | Dafny won't let you forget. Leftover `assume` lines produce a warning, and `dafny run` and `dafny build` stop there.

## The hint you will need most

Dafny doesn't always notice that two sequences are equal when they were built in different ways. Loops over sequences hit this all the time:

@@fix bad_slice|good_slice

Learn these two lines by heart:

```dafny
assert s[..i + 1] == s[..i] + [s[i]];   // one more element
assert s[..|s|] == s;                   // all of it is all of it
```

@@ex Count the zeros|Count how many zeros a sequence contains. First define `CountZeros` as a function that takes elements off the **back** of the sequence, because the loop adds them there. The invariant is about `s[..i]`, and you will need a cousin of the first hint above: `s[..i + 1][..i] == s[..i]`.|ex_count

## Boxes for keeping order

`assert ... by` keeps the details of a small proof away from everything else. A `forall` statement proves something for one arbitrary item, and then you have it for all of them.

@@code tools

:::say
assert a * b >= a by { ... } ~~ `a` times `b` is at least `a`, and here is why.
forall i | 0 <= i < |s| ensures s[i] * 2 > s[i] { ... } ~~ Take any valid position `i`. Here is why twice `s[i]` is more than `s[i]`.
:::

## Why Dafny sometimes misses an obvious "forall"

The solver can't try a `forall` on every value, since there are infinitely many. It waits until it sees an expression with the right shape, called a **trigger**. In the next example, the trigger is `s[i]`.

@@code trig

Mentioning `s[3]` is what wakes the rule up, and then Dafny applies it to 3. When a `forall` you know about seems to be ignored, write an `assert` that mentions the element you care about.

## When it's slow

Verification that takes long, or that passes only now and then, is usually a sign that the solver has too much to look at.

- **Split it up.** Several small lemmas are quicker than a big one.
- **Hide details.** Mark a function `opaque`, and `reveal` it only where its body matters.
- **Help with multiplication.** Products of two variables are hard for solvers. Use the library lemmas in chapter 14.
- **Find the culprit.** `dafny verify --isolate-assertions` checks each assertion separately.

@@code opaque

## What the messages mean

| Message | In other words | Try first |
|---|---|---|
| a postcondition could not be proved | I can't see why your promise holds here | An `assert` before the `return` |
| a precondition for this call could not be proved | You haven't shown that you're allowed to call this | An `if`, or a `requires` of your own |
| this loop invariant could not be proved on entry | It's false before the first trip | Check the starting values |
| this invariant could not be proved to be maintained by the loop | One trip might break it | Add another invariant that explains why not |
| cannot prove termination | I can't see what goes down | A `decreases` clause |
| index out of range | This position may not exist | A bound in `requires` or in an invariant |
| assignment might update an array element not in the enclosing context's modifies clause | You changed something without permission | `modifies a` |
| value does not satisfy the subset constraints | The value may break its type's rule | A check before the assignment |

@@quiz q_partial|yes|Dafny proves this one with an empty body. It has built-in rules for cutting and gluing sequences, and stating the equality is enough to set them off.
