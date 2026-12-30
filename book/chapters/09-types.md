# 9 | Building your own types | Describe your data so well that wrong values can't be written down.

## Start simple: a record

The simplest type of your own bundles a few named values. In Dafny, that's a `datatype`:

@@code person

@@out person

The first `Person` is the name of the type, and the second is the name of its one shape, which you use to build values. Writing `Person("Ana", 31)` needs no `new`, because a datatype is a value, like a number. It never changes, and two people with the same name and age are equal.

### Give it functions

Functions that belong to the type go in braces after it. Inside them, the fields are simply `name` and `age`, and `this` is the whole value.

@@code person_members

@@out person_members

Look at `Birthday`. It can't change Leo, so it returns a new person who is a year older. The old `leo` is still 17.

## Or an object: a class

If you want one Leo who really gets older, you need an object that lives in memory. That's a `class`, and it will look familiar from other languages:

@@code person_class

@@out person_class

The new parts are the ones chapter 7 introduced for arrays. A function that looks at the object says `reads this`, and a method that changes it says `modifies this`. The constructor's `ensures` tells callers what the new object contains, since they can't see inside a constructor either.

| | `datatype Person` | `class Person` |
|---|---|---|
| Create | `Person("Leo", 17)` | `new Person("Leo", 17)` |
| What it is | a value | an object in memory |
| A birthday | gives you a new person | changes this one |
| Two with the same contents | are equal | are still two different objects |
| Functions inside | yes | yes, with `reads this` |
| Methods that change it | no | yes, with `modifies this` |
| Proofs | easy | need more care (chapter 13) |

**Which one?** Start with a datatype. It covers most data, and everything about it is easier to prove. Pick a class when several parts of your program must see the same thing change. Chapter 13 shows how to keep larger classes under control.

## Datatypes: one of several shapes

A datatype can do more than a record. It can list several forms that a value can take. If you know enums with data in Rust, sealed classes in Kotlin or unions in TypeScript, this is the same idea.

@@code datatype

`Rect?` with a question mark asks "is it this case?". `door.(width := 1.2)` makes a copy with one field changed.

:::say
datatype Shape = Circle(radius: real) | Rect(width: real, height: real) | Dot ~~ A `Shape` is a `Circle` with a radius, or a `Rect` with a width and a height, or a `Dot`.
case Rect(w, h) => w * h ~~ If it's a `Rect`, call its two parts `w` and `h`. The answer is `w` times `h`.
door.Rect? ~~ Is `door` a `Rect`?
door.(width := 1.2) ~~ `door`, but with a width of 1.2.
:::

`match` has to cover every case. If you add a new shape next year, Dafny shows you each place that needs attention:

@@err bad_match | The day someone adds `Amber`, this function is rejected until it says what to do.

## Types that contain themselves

A tree is either empty, or a node with two smaller trees. Functions over it follow the same shape:

@@code tree

@@svg mirror | Mirroring swaps left and right at every level. Do it twice and you are back where you started.

A datatype value is always finite: a tree has a last leaf somewhere. For data that never ends, such as a stream of all the Fibonacci numbers, Dafny has `codatatype`. Chapter 12 has examples.

A `lemma` is a method that computes nothing and exists only for its `ensures`. This one proves that mirroring twice changes nothing, **for every tree of any size**. Chapter 10 explains how.

## Types with a condition

Take an existing type and add a rule. Dafny then checks the rule at every assignment.

@@fix bad_subset|good_subset

@@code subset

- `type` makes a **subset type**. A `Percent` is still an `int` and mixes freely with other ints.
- `newtype` makes a **separate type**. You have to convert it with `as`, and the compiler can store it in a small machine integer.

Read `type Percent = x: int | 0 <= x <= 100` as "a `Percent` is an integer `x` such that `x` is from 0 to 100".

`nat` is itself a subset type: `x: int | 0 <= x`.

Dafny wants to see that a type isn't empty, so it looks for one value that fits. It tries simple ones such as 0. When those don't fit, as with `Age`, you name one with `witness`.

### Turn a predicate into a type

The rule can be any predicate. Give it a name, and every value of the type comes with that guarantee:

@@code predtype

`Smallest` never checks that its input is sorted, and it doesn't ask for it in a `requires`. The type already says so. In many languages you would check this again and again. Here you prove it once, at the moment you create the value.

## Generics and "maybe there isn't one"

Types and functions can take type parameters. The most useful example is `Option`, which replaces `null`:

@@code option

You can also pass functions around. This is `map`, written by hand, with a proof that two passes over a list can be merged into one:

@@code lambda

The part `i requires 0 <= i < |s| => f(s[i])` is a small unnamed function with a precondition. It promises to look only at positions that exist.

If you like this style, chapter 12 takes it much further.

:::tip Marks on type parameters
`T(==)` means that values of `T` can be compared when the program runs. `T(0)` means that `T` has a default value, which is handy for `new T[n]`. Add them when Dafny asks.
:::

@@quiz q_update|yes|`p.(x := 9)` builds a new pair. `p` keeps its old value, and `q` takes over the fields you didn't mention.

@@ex A list of your own|Define `List<T>`, with `Length` and `Append`. Then prove that the length of two joined lists is the sum of their lengths.|ex_list
