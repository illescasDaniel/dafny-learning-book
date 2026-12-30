# 13 | Classes and modules | Objects with secrets, and walls between the parts of a program.

## A small class

You met a first class, `Person`, in chapter 9. Here is another small one, and then the questions that classes raise for proofs.

@@code counter

This is familiar: fields, a constructor, methods. `modifies this` gives permission to change the object's own fields.

There is a trap, though. Two variables can point at the **same** object:

@@quiz q_alias|no|`a` and `b` might be one and the same counter. Then changing `a` changes `b`. Add `requires a != b` and it verifies.

## The pattern for real classes

Users of a class shouldn't have to care how it works inside. The usual recipe has three ingredients:

- **A ghost model.** `contents` is the simple idea of the object, as its user sees it.
- **`Valid()`.** A predicate that says how the real fields represent that idea. Every method needs it and restores it.
- **`Repr`.** The set of all objects that belong to this one. It lets the class say "I only touch what is mine".

@@svg repr | The user reasons about the sequence at the top. `Valid()` ties it to the array underneath. The dashed line is Repr.

Here is a stack that grows when it's full. It is longer than anything so far, but every `ensures` is a plain statement about `contents`.

@@code stack

The caller in `Main` never sees the array, and never finds out that it was replaced by a bigger one. Two lines in it need a translation:

:::say
contents == old(contents) + [x] ~~ The contents are what they were at the start, with `x` added at the end.
fresh(Repr - old(Repr)) ~~ Everything in `Repr` that wasn't there at the start was created by this method.
:::

So any object that the stack has taken on is brand new, and can't be one of yours.

:::tip Do I always need this?
No. Prefer datatypes and functions, which need no `Valid()`, no `Repr` and no `modifies`. Use classes when you want things to change in place, for speed or because of how the rest of your system is built.
:::

### Methods that change, functions that look

In a class, this makes a tidy division of work. If an operation only looks at the object, write it as a function with `reads this`. You can then use it in the contracts of the methods:

@@code fn_peek

`Add` could describe its effect without mentioning the field `items` at all. As a method, `Count` couldn't have appeared in an `ensures`.

## Traits

A `trait` is an interface, and its methods carry contracts. Every class that implements it has to live up to them.

@@code trait

## Modules

A `module` groups declarations, and its `export` decides what others can see. `provides` shows a name but hides the body. `reveals` shows everything.

@@code modules

`App` can't tell that a `Celsius` is just an integer. You could switch to `real` tomorrow, and `App` would still verify, because it relies only on the contracts. Notice that `provides` closes the glass box: outside the module, callers of these functions see the contract and not the body, just as with a method. That's why `Warmer` needs an `ensures`.

@@ex A bank account|Write a class `Account` with `Deposit` and `Withdraw`. A withdrawal that is too large should be refused and leave the balance alone. The contract should say exactly when that happens.|ex_account
