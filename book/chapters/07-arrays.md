# 7 | Arrays and memory | Things that change in place need three more words: modifies, reads and old.

So far, values have been like numbers in maths: they never change. That includes sequences. An `array` is different, and the two are easy to mix up, so let's sort them out first.

## Sequence or array?

@@code seq_or_array

@@out seq_or_array

| | `seq<int>` | `array<int>` |
|---|---|---|
| What it is | a value, like a number | a place in memory |
| Create | `[10, 20, 30]` | `new int[3]` |
| Length | `|s|` | `a.Length` |
| Change an element | `s[1 := 99]` gives a **new** sequence | `a[1] := 99` changes it on the spot |
| Grow | `s + [40]` gives a new, longer one | impossible: the size is fixed |
| A second name, `b := a` | an independent value | the **same** array |
| In contracts | nothing special | needs `modifies`, `reads` and `old` |
| Good for | almost everything | speed, and algorithms that work in place |

A few things that often confuse people:

- **The type is `array<int>`.** There is no type called `int[]`. The expressions `new int[3]` and `new int[] [7, 8, 9]` are two ways to *create* an array, and what you get is an `array<int>`.
- **`a[..]` turns an array into a sequence.** It's a snapshot: later changes to the array don't affect it. It's also the easiest way to talk about an array's contents in a contract, as in `key in a[..]`.
- **Arrays never grow.** If you need a list that grows in place, the standard library has `Std.DynamicArray` (chapter 8), and chapter 13 builds one by hand. Most of the time a `seq` is all you need.
- **A grid** is `array2<int>`, created with `new int[2, 3]`.

**Which one should you use?** Start with `seq`. Switch to an array when you need to change a large collection in place, for speed. The rest of this chapter is about what arrays cost you in proofs.

## Saying what you touch

An array lives in memory, several parts of the program can hold it, and anyone holding it can alter it.

Dafny handles this by asking you to be open about it.

- `modifies a` means "this method may change `a`".
- `reads a` means "this function's answer depends on what is in `a`".
- `old(...)` means "the value this had when the method started".

@@code swap

:::say
modifies a ~~ This method may change what is in `a`.
ensures a[i] == old(a[j]) ~~ Afterwards, slot `i` holds what slot `j` held at the start.
ensures forall k :: 0 <= k < a.Length && k != i && k != j ==> a[k] == old(a[k]) ~~ Every other slot `k` still holds what it held at the start.
:::

The third `ensures` matters as much as the first two. Without it, a caller would have to assume that `Swap` might have scribbled over everything else.

@@fn fn_swap | A function can't modify anything, so it returns a new sequence. There is no `modifies`, no `old`, and no need to say what stayed the same, because callers can see it. The price is a copy each time, while `Swap` changes the array where it is.

From the caller's side, it looks like this:

@@code arrays_main#main

@@out arrays_main

Dafny knows that `b` is untouched, because `Swap` only asked for permission to modify `a`.

## Asking permission

@@fix bad_modifies|good_modifies

The benefit goes to callers. If a method has no `modifies`, they can be certain that nothing they own has changed.

:::warn Where to put `old`
`old` looks back at **memory**, so `old(a[i])` is what you want: the element as it was. `old(a)[i]` means "take the same array and look at it now", which is just `a[i]`.
:::

## Functions that look at memory

A function's answer can change when the array changes, so it must say what it looks at:

@@code reads

Without `reads a`, Dafny rejects the predicate, because it looks at memory that it never mentioned.

## Binary search, properly

Binary search is famous for being easy to describe and hard to get right. The idea is to keep a window where the key could still be, and halve it each time. The invariants describe what lies **outside** the window: everything to the left is too small, everything to the right is too big.

@@widget search

@@code binsearch

The search starts by requiring `SortedArray(a)`, the predicate from the last section. Now look at the last promise: when the result is negative, the key is **not in the array at all**. (`a[..]` is the snapshot of the whole array, and `!in` means "is not in".) Tests struggle with that kind of claim. Here it follows from the invariants, because when the window is empty, "outside the window" is everywhere.

:::tip What about the overflow bug?
In many languages, `(lo + hi) / 2` can overflow on huge arrays. That bug sat in Java's own library for years. A Dafny `int` can't overflow. If you switch to fixed-size integers (chapter 14), the verifier makes you deal with it.
:::

@@quiz q_old|no|Both sides of `a[0] > a[0]` mean the value *after* the method, so this asks for a number greater than itself. It should be `a[0] > old(a[0])`.

@@ex Reverse in place|Reverse an array by swapping from both ends. You need two invariants: the outer rim is flipped, and the middle is untouched.|ex_reverse
