# 12 | Functional Dafny | Pure functions, folds, streams and laws that you can prove instead of hope for.

If you enjoy functional programming, you may have noticed that half of Dafny already is a functional language. Its functions are pure, its datatypes and collections never change, and `match` checks that you covered every case. It also goes one step further than most: a function has to finish, for every input that it accepts.

| You might say | In Dafny |
|---|---|
| Algebraic data type | `datatype` |
| Lambda | `x => x + 1` |
| Maybe, Either | `Option` and `Result` in `Std.Wrappers` |
| `do` notation, or `?` in Rust | `:-` |
| Infinite, lazy data | `codatatype` |
| Type class | no direct match, so pass the operations as arguments or use a trait |

## Functions as values

You can store functions, pass them and return them. Dafny has three kinds of arrow, depending on how well behaved the function is:

@@svg arrows | Every function in an inner box also belongs to the boxes around it.

@@code fp_arrows

@@out fp_arrows

:::say
x => x * 2 ~~ The function that takes `x` and gives `x` times 2.
A -> B ~~ A function from `A` to `B` that works for every `A`.
int --> int ~~ A function from `int` to `int` that may not accept every `int`.
x requires x != 0 => 100 / x ~~ The function that takes any `x` except 0 and gives 100 divided by `x`.
:::

In `Compose` and `Add`, a function returns another function. `ApplyAll` accepts one that isn't defined everywhere, and its `requires` makes sure that it's never given a zero.

### What is `f.requires(x)`?

Every function value carries its own precondition around with it, and `f.requires` is how you ask for it. `f.requires(x)` is true when `f` accepts `x`.

You need it because, inside `Call`, nobody knows which function `f` will be. It might refuse some inputs, so Dafny won't let you just call it:

@@fix bad_norequires|fp_requires

`requires f.requires(x)` passes the question on to the caller, who does know. In `Main`, `f` is `invert` and `x` is 5. The precondition of `invert` is `x != 0`, so Dafny checks `5 != 0`, and all is well. With 0, it stops you:

@@err bad_callzero | The precondition of `invert` turns up as the precondition of `Call`.

:::say
requires f.requires(x) ~~ You may only call this if `f` accepts `x`.
requires forall x :: x in xs ==> f.requires(x) ~~ You may only call this if `f` accepts every element of `xs`.
:::

`f.requires` is there for contracts and proofs. A running program can't ask it: `if f.requires(x) { ... }` around ordinary code is rejected.

### Functions that look at memory: `~>`

The third arrow is for functions whose answer also depends on an array or an object. Here, `priceOf` looks up a price in an array that can change:

@@code fp_readsarrow

@@out fp_readsarrow

The same function with the same input gives 20 first and 99 later. That's why `priceOf` has to admit that it `reads prices`, and why its type is `int ~> int`.

`f.reads(x)` is the partner of `f.requires(x)`: it stands for whatever `f` looks at when you give it `x`. `Call` passes both on to its caller.

:::say
int ~> int ~~ A function from `int` to `int` that may refuse some inputs, and may look at memory that can change.
reads f.reads(x) ~~ This function looks at whatever `f` looks at for `x`.
:::

| Arrow | May refuse inputs | May look at memory | When you call it, you need |
|---|---|---|---|
| `A -> B` | no | no | nothing |
| `A --> B` | yes | no | `f.requires(x)` |
| `A ~> B` | yes | yes | `f.requires(x)`, and `reads f.reads(x)` inside a function |

Most of the time you'll want `->`. The other two are for helpers that should accept more kinds of functions.

@@quiz q_partialfn|no|`int -> int` promises an answer for every integer, and this function has none for 0. Write `x requires x != 0 => 100 / x` and give it the type `int --> int`.

## Map, filter, fold

These three replace most loops. Here they are on a list of our own, together with two laws:

@@code fp_hof

@@out fp_hof

Many functional programmers rely on laws like these when they tidy up code. Here they are **proved**, for every list and every function. Your refactoring has a certificate.

In real programs, use the ready-made versions for `seq` from the standard library:

@@code fp_pipeline

@@out fp_pipeline

## Rules you can combine

A predicate is a value of type `A -> bool`, so you can build new rules out of old ones, like bricks:

@@code fp_predicates

@@out fp_predicates

`KeepTwice` proves that filtering twice is the same as filtering once with both rules. With that law in hand, you can merge two passes over your data and know that nothing changes.

## Which way do you fold?

A fold collapses a list into one value. `FoldLeft` starts at the front and `FoldRight` starts at the back. See when that matters:

@@widget fold

## When you may cut the work up

Suppose the list is huge, and you want to fold its pieces on several machines and combine the answers. When is that safe? You need two things: grouping doesn't matter, and there is a neutral starting value. Such a pair is called a **monoid**. Addition with 0 is one, and so is joining strings with `""`.

@@svg foldsplit | Fold each half, combine the two answers, and you get what one long fold would give.

@@code fp_monoid

(`T(!new)` means that `T` contains no objects from memory. Dafny asks for it when a `forall` ranges over every value of a type.)

This lemma is the reason why map-reduce works. It holds for any type and any operation that passes the two tests.

## Recursion without the stack

Every ordinary recursive call has to be remembered until its result comes back. That memory is the stack, and a deep recursion can use it up. Compare two ways to calculate the factorial of 4:

@@widget stack

On the left, the multiplications pile up and are only done on the way back. On the right, a second argument carries the answer so far, usually called an **accumulator**. Nothing is waiting, so each call can simply replace the one before. That is a **tail call**, and it's a loop in disguise.

### A worker and a wrapper

You may know this pattern from other languages: a small helper does the work with an extra argument, and an outer function hides it. In Python, the helper often lives inside:

```python
def factorial(n):
    def go(n, acc):
        if n == 0:
            return acc
        return go(n - 1, acc * n)
    return go(n, 1)
```

Python doesn't turn tail calls into loops, so `factorial(5000)` still fails with a `RecursionError`, in spite of the accumulator. In Dafny, the same pattern really does become a loop.

A Dafny function can't be defined inside another one, and an unnamed `x => ...` function can't call itself. So the helper goes next to the function:

@@code fp_worker

@@out fp_worker

The interesting part is the lemma. You might try to prove `Go(n, 1) == Factorial(n)` directly, and you'd get stuck, because after one step the accumulator is no longer 1. So prove what the worker does for **any** `acc`. The fact you wanted is then the special case where `acc` is 1.

For `Factorial`, all of this is an exercise. Chapter 5 showed that Dafny adds the accumulator by itself.

:::tip Hiding the worker
Put both functions in a module and `export` only the wrapper (chapter 13). Nobody outside can call the worker with a strange `acc`.
:::

### Where you really need it

`Fib` calls itself twice, so Dafny can't help on its own. With **two** accumulators, you can walk along the sequence instead, one step at a time:

@@code fp_fib

@@out fp_fib

Look at the body of `FastFib`. It starts with a call to the lemma, followed by `;`. A function body may begin with lemma calls and `assert`s like this. They help the proof of the `ensures`, and they're gone when the program runs.

The plain `Fib(90)` would need several billion billion calls. This one needs 90 steps, there's no loop with invariants, and the `ensures` guarantees that the answer is the same. `by method` in chapter 4 gets you there with a loop. This is the functional way.

Did you notice that the lemma does the job of an invariant? "`a` and `b` are `Fib(k)` and `Fib(k + 1)`" is precisely what you would write above the loop.

@@ex The largest element|`Biggest` finds the largest number in a list, by comparing after the recursive call. Write a worker `BiggestFrom(best, xs)` that carries the best number so far, and prove what it does for any `best`. You will need `decreases xs` on both the worker and the lemma, because Dafny's first guess starts with `best`, which can grow.|fp_tail

## The monad laws, with empty proofs

`Bind` chains steps that may fail. For `Option`, that is what `:-` does behind the scenes. The three laws say that chains can be regrouped freely, and Dafny needs no help with any of them:

@@code fp_monad

## Lists that never end

A `codatatype` can be infinite. Its parts are worked out only when somebody asks for them.

@@code fp_stream

@@out fp_stream

`From` calls itself for ever, and Dafny accepts it, because each call delivers one element before the next. A `greatest lemma` does the same for proofs. It shows that the two streams agree on the first element, and then carries on with the rest.

### All the Fibonacci numbers at once

Here is a stream that is more fun: every Fibonacci number, in order, without end.

@@code fp_fibstream

@@out fp_fibstream

`Fibonacci(current, next)` hands over `current` and carries on with the next pair. You've seen that pair before: they are the two accumulators of `FibGo`, earlier in this chapter. The loop, the tail-recursive worker and the endless stream are one idea in three costumes.

`Take` and `Nth` decide how much of the stream is ever worked out. And `StreamIsFib` proves that what comes out is right: element number `n` is `Fib(n)`, for every `n`.

## A larger example: a set that remembers its past

This is a search tree that is never modified. `Insert` returns a new tree, and the old one stays valid. You get undo for free, and it's safe to share between threads.

@@svg share | Inserting 7 copies the path down to it. The left branch belongs to both versions.

@@code fp_set

@@out fp_set

**What to notice.** The contract doesn't mention left or right. It says that the keys afterwards are the keys before, plus `x`. There is also no `modifies`, no `old` and no `Valid()` to look after. Compare that with the `Stack` class in the next chapter, and you'll see why functional code is so pleasant to verify.

**Make it yours.** Write `Remove`. Deleting a node with two children is the interesting case.

@@ex Map is a fold|Show that `Map` can be written with `FoldRight`, and prove that the result is always the same.|ex_mapfold
