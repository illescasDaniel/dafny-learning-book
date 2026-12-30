# 18 | Cheat sheet | The whole book on a couple of screens.

## Words for the verifier

| Word | Goes on | Says |
|---|---|---|
| `requires` | methods, functions, lemmas | what must be true before |
| `ensures` | methods, functions, lemmas | what will be true after |
| `invariant` | loops | what is true at the top of every trip |
| `decreases` | loops, recursion | what goes down |
| `modifies` | methods, loops | what may change |
| `reads` | functions | what the answer depends on |
| `assert` | anywhere in a body | check this, then use it |
| `assume` | anywhere in a body | trust me for a moment |
| `old(e)` | contracts, bodies | `e` when the method started |
| `fresh(o)` | contracts | `o` was created by this method |
| `ghost` | variables, functions | only for proofs |

## How to read the symbols

| You see | You say |
|---|---|
| `x := 3` | `x` becomes 3 |
| `x == 3` | `x` equals 3 (a question or a claim) |
| `x :| P(x)` | let `x` be something such that `P(x)` is true |
| `x :- F()` | let `x` be the value from `F()`, or stop and pass the failure on |
| `A ==> B` | if A, then B |
| `A <==> B` | A exactly when B |
| `forall x :: P(x)` | for every `x`, `P(x)` is true |
| `exists x :: P(x)` | there is an `x` such that `P(x)` is true |
| `x <- s` | `x` taken from `s` |
| `set x | P(x)` | the set of all `x` such that `P(x)` is true |
| `x => x + 1` | the function that takes `x` and gives `x + 1` |
| `A -> B` | a function from `A` to `B` |
| `old(e)` | `e`, as it was at the start |
| `s[..i]`, `s[i..]` | the first `i` elements of `s`, and the rest |
| `s[i := v]` | `s`, but with `v` at position `i` |
| `v.(field := e)` | `v`, but with `field` set to `e` |

## Shapes worth remembering

```dafny
// A loop over a sequence
for i := 0 to |s|
  invariant Good(result, s[..i])

// Sorted
forall i, j :: 0 <= i < j < |s| ==> s[i] <= s[j]

// Every element, or some element, when positions don't matter
forall x <- s :: x > 0
exists x <- s :: x == 0

// Everything else is unchanged
ensures forall k :: 0 <= k < a.Length && k != i ==> a[k] == old(a[k])

// Nothing lost or invented
ensures multiset(r) == multiset(s)

// Refused in exactly these cases
ensures res.Failure? <==> amount > balance

// Round trip
ensures Decode(Encode(x)) == x

// Induction
lemma L(n: nat) ensures P(n) { if n > 0 { L(n - 1); } }

// Prove it for all, one arbitrary case at a time
forall i | 0 <= i < n ensures P(i) { ... }
```

## Types at a glance

| Type | Example | Notes |
|---|---|---|
| `bool`, `int`, `nat`, `real` | `true`, `-3`, `7`, `2.5` | numbers have no size limit |
| `char`, `string` | `'a'`, `"hi"` | a string is a `seq<char>` |
| `seq<T>` | `[1, 2, 3]` | the everyday list |
| `set<T>`, `multiset<T>` | `{1, 2}`, `multiset{1, 1}` | no order |
| `map<K, V>` | `map["a" := 1]` | a dictionary |
| `(A, B)` | `(1, "one")` | parts are `.0` and `.1` |
| `array<T>` | `new int[3]` | fixed size, changed in place |
| `datatype` | `Some(3)` | one of several shapes |
| `class` | `new Counter()` | an object in memory |
| `A -> B` | `x => x + 1` | a function as a value |

Everything above `array` is a value and never changes. Arrays and objects live in memory, and need `modifies` and `reads`.

## Method or function?

| | `function` | `method`, `lemma` |
|---|---|---|
| Callers know | the body and the `ensures` | only the `ensures` |
| Needs an `ensures` | only for facts that aren't obvious | for everything callers should know |
| Can be used in contracts | yes | no |
| Loops | no, except inside `by method` | yes |
| Printing, changing memory | no | yes, except in a `lemma` |

An `opaque` function, or one that a module only `provides`, hides its body like a method.

## Function types

| Type | Meaning |
|---|---|
| `A -> B` | works for every `A` |
| `A --> B` | may have a precondition, so check `f.requires(x)` |
| `A ~> B` | may also read memory that can change |

## Prove it or test it?

| Worry | Use |
|---|---|
| Odd inputs, indexes, overflow, broken rules | a proof |
| The contract may not say what I meant | examples and unit tests |
| Files, networks, other languages | integration tests |

`assert` is checked before the program runs. `expect` is checked while it runs.

## When you are stuck

1. Is it true? Try small values by hand.
2. Which part does Dafny not know? Move an `assert` upwards until it turns green.
3. Is it a loop? Strengthen the invariant.
4. Is it a method call? Look at its `ensures`.
5. Is it recursive? Write a lemma, and call it on the smaller case.
6. Is it about sequences? Assert how the pieces fit together.

## Where to go next

- [The Dafny reference manual](https://dafny.org/latest/DafnyRef/DafnyRef) covers every detail of the language.
- [The guides and tutorials on dafny.org](https://dafny.org/latest/toc) go deeper into sets, sequences, lemmas and termination.
- *Program Proofs*, by K. Rustan M. Leino, who designed Dafny, is a textbook full of exercises.
- The [Dafny blog](https://dafny.org/blog/) has worked examples and shows new features.

The best next step is a small problem of your own. Pick a function from your last project, write down what it promises, and see whether Dafny agrees.
