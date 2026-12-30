# 6 | Proving that it ends | Every loop and every recursive call needs a number that keeps going down.

Dafny also proves that your program **finishes**. An endless loop is a bug, and it's a special danger for proofs: a function that calls itself for ever could "prove" anything.

The argument is simple. Find a value that gets smaller on every trip and can't go below zero. A staircase with a floor has only so many steps.

@@svg stairs | Each trip goes down at least one step, and there is a floor. So the trips must run out.

You name that value with `decreases`:

@@code term

:::say
decreases n ~~ On every trip, `n` gets smaller, and it never goes below 0.
decreases b ~~ Every time it calls itself, `b` gets smaller.
:::

Most of the time you can leave it out. Dafny guesses, and it's good at simple cases such as `while i < n`. You need to write it when the guess fails.

## When the guess fails

`Climb` goes up in twos until it reaches the target:

@@fix bad_term|good_term

Dafny is right to complain. If the target is 5, then `n` goes 0, 2, 4, 6, 8 and sails past it for ever. Changing `!=` to `<` fixes a real bug.

## What can go down

| Kind of value | What "smaller" means |
|---|---|
| `nat`, or an `int` that stays at 0 or above | the ordinary meaning |
| `seq`, `string` | a shorter piece of it |
| `set` | a proper subset |
| a `datatype` value | a part of it, such as a branch of a tree |
| a list, such as `decreases m, n` | the first one that differs gets smaller |

If a counter stops at some other number, subtract that number. For a loop that runs down to -10, write `decreases n + 10`.

The last row handles strange cases such as Ackermann's function. The second argument may jump up enormously, as long as the first one has gone down:

@@code ackermann

Read `decreases m, n` as "`m` gets smaller, or `m` stays the same and `n` gets smaller".

## When nobody knows

Does this loop always finish? It is a famous open problem, and Dafny won't solve it for you. You can say openly that you make no promise:

@@code collatz

Read `decreases *` as "I don't promise that this ends". It spreads. Any method that calls this one must carry it as well, so the uncertainty stays visible.

This way out exists for **methods only**. A function has to finish, with no exceptions:

@@err bad_star | Callers can use a function's body as a fact. A function that never finishes has no value, and pretending that it did could "prove" nonsense.

@@quiz q_term|yes|`lo` goes up or `hi` goes down on every trip, so the gap `hi - lo` always shrinks. Dafny's guess for a condition `lo < hi` is exactly `hi - lo`.

@@ex Two piles|Take one item from either of two piles until one is empty. Neither pile shrinks every time, so what does?|ex_two
