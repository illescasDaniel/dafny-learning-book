# 8 | Sequences, sets and maps | Collections you can write down, compare and prove things about.

You've been using `seq` since chapter 3, and chapter 7 compared it with arrays. Here is the whole family. Dafny's built-in collections are **values**. "Changing" one gives you a new one, and the original stays as it was. That makes them easy to reason about, so use them for specifications, and for real code too when speed isn't critical.

@@svg collections | The same letters in four kinds of collection.

@@code collections

## Operations at a glance

| | `seq` | `set` | `multiset` | `map` |
|---|---|---|---|---|
| Size | `|s|` | `|s|` | `|s|` | `|m|` |
| Contains | `x in s` | `x in s` | `x in s` | `k in m` (keys) |
| Look up | `s[i]` | | `m[x]` (count) | `m[k]` |
| Combine | `s + t` | `s + t` | `s + t` | `m + n` (`n` wins) |
| Remove | | `s - t` | `s - t` | `m - {k}` |
| Change one | `s[i := v]` | | `m[x := n]` | `m[k := v]` |

:::say
s[1..3] ~~ `s` from position 1 up to, but not including, position 3.
s[..2] ~~ The first 2 elements of `s`.
s[2..] ~~ `s` without its first 2 elements.
s[0 := 99] ~~ `s`, but with 99 at position 0.
ages["Leo" := 9] ~~ `ages`, but with "Leo" at 9.
:::

## No reading past the end

There is no "index out of bounds" crash in verified code. You have to show that the position exists:

@@err bad_index | Add `requires |s| > 2`, or check with an `if` first.

It works the same way for maps. `m[k]` is allowed only where Dafny knows that `k in m`.

## Building collections with a rule

@@code comprehension

@@out comprehension

:::say
seq(6, i => i * i) ~~ A sequence of 6 elements, where element number `i` is `i` times `i`.
set x | 0 <= x < 10 && x % 2 == 0 ~~ The set of all `x` such that `x` is from 0 to 9 and even.
map x | 1 <= x <= 3 :: x * x * x ~~ The map that takes each `x` from 1 to 3 to `x` cubed.
var x :| x in evens && x > 6; ~~ Let `x` be a number such that it's in `evens` and above 6.
:::

A single bar `|` reads as "such that", and so does the bar in `:|`. That operator is called **assign such that**. Compare it with `:=`:

- `x := 8` says **which value** `x` gets.
- `x :| x > 6` says **what must be true** of `x`, and leaves the choice open.

You have to convince Dafny that at least one such value exists, which is why the line before it names 8. In chapter 10, `:|` turns out to be a key tool for proofs.

## Tuples

A tuple bundles a few values of different types, when a full datatype would be too much:

@@code tuples

@@out tuples

## More collections in the standard library

The four built-in collections cover most needs. Dafny's standard library adds helpers for them, and two collections that you change in place. To use it, add `--standard-libraries` when you run Dafny, and `import` what you need. Chapter 14 covers the library properly.

- **A list that grows in place:** `Std.DynamicArray`
- **A dictionary that changes in place:** `MutableMap`, in `Std.Concurrent`
- **Safe lookups, removing keys from a `map`:** `Std.Collections.Map`
- **`Map` and `Filter` over a `set`:** `Std.Collections.Set`
- **`Map`, `Filter`, folds, sorting and splitting for a `seq`:** `Std.Collections.Seq` (chapter 14)
- **A ready-made binary search on an `array`:** `Std.Collections.Array`
- **"maybe a value", or a value or an error:** `Option` and `Result`, in `Std.Wrappers` (chapter 14)

### A list that grows: DynamicArray

It's like `ArrayList` in Java or a Python list: an object that you push onto, and it makes room by itself.

@@code std_dynarray

@@out std_dynarray

`items` is a ghost: the sequence that the list stands for, there for your proofs. To read an element while the program runs, use `At`. It's built just like the `Stack` in chapter 13.

### A dictionary that changes: MutableMap

@@code std_mutmap

@@out std_mutmap

There's a catch. `MutableMap` is made for sharing between threads, so the verifier doesn't track what is in it. All it knows is the rule you gave at the start, here "no negative counts". After `Put("tea", 5)`, Dafny can't prove that `Get("tea")` finds anything, which is why the code checks `tea.Some?`.

:::tip Usually a plain `map` is better
Keep a `map` in a variable and replace it: `stock := stock["tea" := 5];`. Dafny then knows exactly what's inside, and you can prove things about it. Reach for `MutableMap` only when you need speed or sharing.
:::

### Helpers for maps and sets

@@code std_setmap

@@out std_setmap

`Map.Get` returns an `Option`: `Some(3)` when the key is there, and `None` when it isn't. That way you can look up a key without proving first that it exists.

### Binary search, ready-made

@@code std_arraysearch

@@out std_arraysearch

It found 8 at position 3. This is the search from chapter 7, already proved. It works for any type, as long as you tell it how to compare two values.

## Multisets are for "nothing lost"

How do you say that sorting didn't drop or invent an element? Compare the contents while ignoring the order:

```dafny
ensures multiset(result) == multiset(input)
```

You will use that line in chapter 15, and probably every time you rearrange something.

@@quiz q_set|yes|A set ignores repeats, so `{1, 1, 2}` and `{2, 1}` are equal. A multiset counts them, so there the two are different.

@@ex Remove duplicates|Return the same elements with every repeat removed. The contract needs two parts: the same members, and no two positions equal.|ex_dedup
