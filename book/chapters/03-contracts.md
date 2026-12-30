# 3 | Contracts | Say what you need and what you promise. Dafny holds both sides to it.

A contract has two parts. `requires` is the **precondition**: what the caller must make sure of. `ensures` is the **postcondition**: what the method guarantees in return.

@@svg contract | The caller has to get through the first gate. In exchange, everything that comes out of the second gate is guaranteed.

Each side has one job and gets one benefit:

| | Has to prove | Gets to assume |
|---|---|---|
| The method's author | every `ensures` | every `requires` |
| The method's caller | every `requires` | every `ensures` |

:::say
requires count > 0 ~~ You may only call this if `count` is above 0.
ensures y == x + x ~~ When it finishes, `y` equals `x` plus `x`. Promised.
:::

## Breaking the caller's side

`Average` divides by `count`, so it demands a positive one. This caller passes the length of a list, and forgets that a list can be empty:

@@fix bad_requires|good_requires

The bug sits in `Report`, so that is where the error appears. Nobody needs to wait for a division by zero in production to find it.

## Callers see only a method's contract

This one surprises almost everyone, so it's best to meet it early. It is about **methods**. Functions behave differently, as you'll see in a moment.

@@fix bad_opaque|good_opaque

It is obvious to you that `Double(4)` is 8. When Dafny looks at a **method** call, it sees only the contract, never the body. No `ensures`, no knowledge.

That is a feature. You can rewrite the inside of a method completely, and as long as the contract still holds, no caller can break. It also keeps verification fast, because each method is checked alone.

### A function is see-through

Now change one word. Write `Double` as a `function`, and the same test passes without any `ensures`:

@@fn fn_double | The body of a function is a definition, like `double(x) = x + x` in maths, and callers can use it.

@@svg glass | A method is a closed box with a label. A function is a glass box.

So why not use functions for everything? Because a function can only be a single expression that calculates something. It can't print or change memory, and it has no `for` or `while`. To repeat something, a function calls itself, or uses helpers built that way, such as `Map`, `Filter` and `FoldLeft`. Chapter 12 is all about that style, and chapter 4 compares functions and methods properly. Until then, this is enough: **if a caller doesn't know something about a method, look at its `ensures`.**

Wherever this difference matters later on, you'll find a box like the one above, showing the same thing as a function.

## A weak promise is easy to keep

Back to methods. Have a look at this `Max`. It verifies.

@@code weakmax

The contract only asks for something at least as large as both numbers, and a huge number fits. The proof is right and the *specification* is wrong. Say everything you mean:

@@code goodmax

@@fn fn_max | With a function, there is no gap for a weak contract to leave open. Callers know exactly what it calculates. You can still add an `ensures` to a function, and it's a good way to spell out facts that aren't obvious from the body.

:::tip A habit worth having
After writing an `ensures`, try to imagine the laziest or silliest body that would satisfy it. If you find one, a clause is missing.
:::

## Talking about many things at once

To make promises about whole collections, you need two words from logic: `forall` (every one) and `exists` (at least one).

@@code quant

A `predicate` is a function that answers yes or no.

:::say
forall i :: 0 <= i < |s| ==> s[i] > 0 ~~ For every `i`: if `i` is a valid position in `s`, then the element there is positive.
exists i :: 0 <= i < |s| && s[i] == x ~~ There is an `i` such that `i` is a valid position in `s` and the element there is `x`.
forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j] ~~ For every two positions, the element at the earlier one is at most the element at the later one.
:::

`|s|` is the length of `s`, and the double colon `::` is just the pause after "for every `i`" or "there is an `i`". The arrow `==>` means "implies", or "if ... then ...".

| Symbol | Meaning |
|---|---|
| `&&` `||` `!` | and, or, not |
| `==>` | implies |
| `<==>` | exactly when ("if and only if") |
| `forall x :: P(x)` | P is true for every x |
| `exists x :: P(x)` | P is true for some x |

## One arrow or two?

The two arrows look like maths, but you use both ideas every day.

**`==>` is a promise in one direction.** "If it's raining, the ground is wet." It says nothing about dry days. The ground could still be wet because somebody washed the street, and the promise isn't broken.

**`<==>` goes in both directions.** "The ground is wet exactly when it's raining." Now a wet street on a dry day does break it. In maths this is called **if and only if**, often shortened to "iff" and written ⇔.

Switch the two facts on and off, and watch which statement survives:

@@widget rain

The only thing that breaks `==>` is the left side being true while the right side is false. `<==>` needs both sides to agree: both true, or both false.

With numbers, it looks like this:

@@code arrows_num

The direction matters. Turn the first arrow round and it's no longer true, because 7 is above 5 and not above 10:

@@err bad_arrows | "If A then B" and "if B then A" are two different claims.

### Why it matters in a contract

Here is a rule that sounds right: "if we say yes, the person is at least 18". One arrow lets a useless method through:

@@code vote_lazy

It never says yes, so it never breaks the promise. You also wanted "and if they are at least 18, we say yes". That's the second direction, and `<==>` covers both at once:

@@fix bad_vote|good_vote

:::say
ok ==> age >= 18 ~~ If `ok`, then `age` is at least 18.
ok <==> age >= 18 ~~ `ok` exactly when `age` is at least 18.
:::

:::tip Which one do I want?
Use `==>` when you only care about one situation, as in "**if** the item was found, its position is valid". Use `<==>` when the answer has to be right both ways, as in "we refuse **exactly when** there isn't enough money".
:::

:::warn `forall` goes with `==>`
Write `forall i :: 0 <= i < |s| ==> s[i] > 0`. With `&&` in place of the arrow, you would be claiming that every number in the world is a valid position in `s`. With `exists` it's the other way round, and `&&` is the right partner.
:::

### A shorter way: `<-`

Often you don't care about positions, only about the elements. Then you can use `<-`, which you can read as "taken from":

@@code taken_from

`forall x <- s :: x > 0` means "for every `x` in `s`, `x` is positive". It also picks the right partner for you, so you can't mix up `==>` and `&&`:

| Short | Long |
|---|---|
| `forall x <- s :: P(x)` | `forall x :: x in s ==> P(x)` |
| `exists x <- s :: P(x)` | `exists x :: x in s && P(x)` |

`AlmostEqual` takes two elements at once, in every combination. Each pair is checked both ways round, so any two values differ by at most 1.

You get the values and not their positions. To say that a list is sorted, you still need `i` and `j`. And don't confuse `<-` with `->`, which is the type of a function (chapter 12).

@@quiz q_false|yes|It verifies, even though a number can't be both 1 and 2. `requires false` means that nobody can ever call this method, so the promise never has to be kept. If a proof seems too easy, check whether your preconditions contradict each other.

@@ex Clamp a number|Write `Clamp(x, lo, hi)`, which forces `x` into the range from `lo` to `hi`. The hard part is the contract. What should happen when `x` is already inside? Below? Above?|ex_clamp
