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


:::say
lemma Gauss(n: nat) ~~ Here is a fact called `Gauss`, for every `n` from 0 up.
ensures Sum(n) == n * (n + 1) / 2 ~~ The fact: the sum of the numbers up to `n` is `n` times `n + 1`, divided by 2.
Gauss(n - 1); ~~ I may use this fact for the number before.
:::
Using a lemma inside its own proof may look like cheating. Dafny makes sure that the argument goes down, as it does for any recursion, so the proof can't go round in circles.

:::tip Why do some lemmas have an empty body?
Dafny tries this simple kind of induction by itself. `Gauss` passes even if you delete its body, and so does `MirrorTwice` in chapter 9. It's written out here so that you can see how it works. You'll need it as soon as the automatic attempt fails, as it does for `ReverseTwice` below.
:::

## Showing your working: calc

When a proof is a chain of equalities, `calc` lets you write it as you would on paper. Each line has to equal the next, and a hint in braces explains a step. If you leave out the `==` between the lines, Dafny assumes it.

@@code gauss_calc

Read `== { Gauss(n - 1); }` as "which equals, because of `Gauss` for `n - 1`, ...".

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

`Divides(d, n)` says "**there is** a whole number `k` such that `n` is `k` times `d`". It promises that the number exists, and doesn't tell you what it is or give you a name for it. To work with that number, you first have to call it something. That's what `:|` is for.

@@code witness

:::say
exists k: int :: n == k * d ~~ There is an integer `k` such that `n` equals `k` times `d`.
var j: int :| a == j * d; ~~ Let `j` be an integer such that `a` equals `j` times `d`.
:::

It's what you do on paper when you write "`a` is even, so let `a = 2j`". Nothing is calculated here. You know that such a number exists, and you give it a name.

Here is the whole proof in words, with `d = 3`, `a = 12` and `b = 6` as an example:

| Step | In general | Example |
|---|---|---|
| Unpack `Divides(d, a)` | `a` is some number times `d`; call it `j` | 12 is 4 times 3 |
| Unpack `Divides(d, b)` | `b` is some number times `d`; call it `k` | 6 is 2 times 3 |
| Put them together | so `a + b` is `j + k` times `d` | 18 is 6 times 3 |

The last line proves `Divides(d, a + b)`, because it shows the number that `exists` asks for: `j + k`. Such a value is called a **witness**.

So there are two directions to remember:

- **You know that something exists:** use `:|` to give it a name.
- **You want to prove that something exists:** show Dafny one value that fits.

:::tip Isn't `j` just `a / d`?
Yes, as long as `d` isn't 0. The lemma also covers `d == 0`, where dividing isn't allowed. And `:|` hands you exactly the fact you need, `a == j * d`, while with `a / d` you'd still have to show that nothing is left over.
:::

Dafny accepts a `:|` line only if it's sure that such a value exists. Here it knows that from the `requires`.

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
