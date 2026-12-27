# 10 | Writing proofs | A proof is a program whose only output is certainty.

Most of the time Dafny finds the proof alone. When it can't, you help by writing down a step it missed. You already know the tools, because proofs in Dafny are written like code.

| In code | In a proof |
|---|---|
| a method | a **lemma** |
| its `ensures` | the statement you are proving |
| calling it | using the fact |
| `if` | splitting into cases |
| recursion | **induction** |

## The smallest step: assert

`assert P;` asks Dafny to check `P` at that point, and then to remember it. It's both a question and a hint.

## Falling dominoes

To prove something for every natural number, you need two things. It's true for 0. And whenever it's true for one number, it's true for the next. That is induction, and it works like a row of dominoes. Try switching each part off:

@@widget dominoes

In Dafny, the base case is the simple branch of an `if`, and the step is a **recursive call to the lemma**. Here is the famous formula for 1 + 2 + ... + n:

@@code gauss

Read `Gauss(n - 1);` as "I may use this fact for the number before". Dafny makes sure that the argument goes down, as it does for any recursion, so the proof can't go round in circles.

:::tip Why do some lemmas have an empty body?
Dafny tries this simple kind of induction by itself. `Gauss` passes even if you delete its body, and so does `MirrorTwice` in chapter 9. It's written out here so that you can see how it works. You'll need it as soon as the automatic attempt fails, as it does for `ReverseTwice` below.
:::

## Showing your working: calc

When a proof is a chain of equalities, `calc` lets you write it as you would on paper. Each line has to equal the next, and a hint in braces explains a step. If you leave out the `==` between the lines, Dafny assumes it.

@@code gauss_calc

## Lemmas make fast code possible

Here is why this is worth doing. The definition adds `n` numbers. The method below does one multiplication, and it is proved to give the same result:

@@code uselemma

Lemmas follow the rule for methods from chapter 3: a caller gets the `ensures` and never sees the body. That's what you want here, because nobody needs to read a proof again in order to use the result.

The call to `Gauss(n)` disappears when the program is compiled. It only tells the verifier which fact to use.

## A proof in two parts

Reversing a list twice gives back the original. That is plainly true, yet Dafny can't manage it alone:

@@fix bad_revrev|revrev

The missing piece is a fact about how `Reverse` treats two lists glued together. Finding a helper like `ReverseConcat` is the creative part of proving. When you get stuck, look at the expression in front of you and ask, "What would I need to know to simplify this?"

## Proving things that exist

A claim that begins with "there is a..." hides a value. Use `:|` to unpack it and give it a name. To prove such a claim, show the value.

@@code witness

## Proof by contradiction

Suppose the opposite, and reach something impossible. `assert false` marks the spot.

@@code contradiction

## A proof from 300 BC

Euclid showed that the prime numbers never run out. Take any `n`, multiply all the numbers up to it, and add 1. Whatever prime divides the result must be larger than `n`. Everything you need for it is in this chapter:

@@code primes

`AlwaysABiggerPrime` is a lemma that **returns** the prime. That is how you prove that something exists by building it.

@@quiz q_square|yes|It holds for every whole number, including negative ones, and the solver can see that without help. Always try the empty proof first.

@@ex Odd numbers make squares|1 = 1², 1 + 3 = 2², 1 + 3 + 5 = 3². Prove that the first `n` odd numbers always add up to `n * n`.|ex_odds
@@ex Reversing keeps the length|Prove that `Reverse(s)` has as many elements as `s`.|ex_revlen
