# 2 | The everyday language | Variables, numbers, branches and loops. If you know any other language, this will be quick.

Leave the proofs aside for one chapter. Underneath them, Dafny is a friendly general-purpose language with a small syntax.

@@code tour

@@out tour

A few habits to pick up:

- `:=` assigns and `==` compares. A single `=` is used only in definitions, such as `datatype` and `type`.
- Types go after the name: `apples: int`. You can leave them out when Dafny can work them out.
- `if` can be a statement with braces, or an expression with `then` and `else`.
- `for i := 0 to 3` visits 0, 1 and 2. The upper end is left out.

:::say
var name := "Daphne"; ~~ Let `name` be "Daphne".
var apples: int := 3; ~~ Let `apples`, an integer, be 3.
a, b := b, a; ~~ `a` becomes `b` and, at the same moment, `b` becomes `a`.
a == 2 && b == 1 ~~ `a` equals 2 and `b` equals 1. This is a question or a claim, and it changes nothing.
:::

## Numbers behave like maths

This is the first pleasant surprise. An `int` is a true integer with no maximum size, and a `real` is an exact fraction. Every line here is proved:

@@code numbers

:::warn Watch out for negative division
Dafny never lets the remainder be negative, so `-7 / 2` is `-4`. In Java, C# or JavaScript, truncating that division gives `-3`. Python's `-7 // 2` also gives `-4`, but the two disagree again when the divisor is negative.
:::

## The basic types

| Type | Holds | Example |
|---|---|---|
| `bool` | true or false | `ripe && !sold` |
| `int` | any whole number | `-12` |
| `nat` | a whole number from 0 up | `7` |
| `real` | an exact decimal or fraction | `2.50` |
| `char` | one character | `'a'` |
| `string` | a sequence of characters | `"hi"` |
| `bv8` | 8 raw bits, wraps around | `0xFF as bv8` |

## The rest of the family

Those are the simple types. Dafny also has everything you'd expect for holding many values, under names that may be new to you:

| If you're looking for | Dafny has | Looks like | Chapter |
|---|---|---|---|
| a list | `seq<T>` | `[2, 3, 5]` | 8 |
| a dictionary | `map<K, V>` | `map["Ana" := 31]` | 8 |
| a set | `set<T>` | `{1, 2, 3}` | 8 |
| a tuple | `(A, B)` | `(1, "one")` | 8 |
| an array you change in place | `array<T>` | `new int[3]` | 7 |
| a struct or record | `datatype` | `Person("Ana", 31)` | 9 |
| an enum or union | `datatype` | `Circle(2.0)` | 9 |
| an object | `class` | `new Person("Leo", 17)` | 9, 13 |
| "maybe nothing", or an error | `Option`, `Result` | `Some(3)`, `Failure("no")` | 9, 14 |

@@code types_tour

@@out types_tour

Two things to know right away:

- **`seq` is the everyday list**, and you'll see it from the next chapter on. `|s|` is its length and `s[0]` its first element. A `string` is simply a `seq<char>`, so everything that works on sequences works on text.
- **None of these can be changed in place**, except arrays and objects. "Adding" to a sequence gives you a new, longer sequence. That sounds wasteful, and it's what makes them so easy to prove things about. Chapter 7 explains the difference properly.

## Methods can return several things

A `method` is a block of code that does something. It names its results as well as its inputs, and it can have more than one of each.

@@code divmod

You can set a result by name, as here, or write `return q, r;`.

The parts in yellow say what the method needs and what it delivers. That is what the next chapter is about.

@@quiz q_div|no|`-1 / 2` is `-1` in Dafny. The remainder has to be 0 or more, and `-1 == 2 * (-1) + 1` is the only way to manage that.
