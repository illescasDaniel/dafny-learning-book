# 14 | The standard library | Ready-made code and ready-made proofs. Look here before you write your own.

Dafny comes with a library whose code is itself verified. You met its extra collections in chapter 8. This chapter covers the rest. Switch it on with a flag:

```sh
dafny run --standard-libraries demo.dfy
```

In a project, put it in a file called `dfyconfig.toml` next to your code, and your editor picks it up as well:

```toml
includes = ["**/*.dfy"]

[options]
standard-libraries = true
```

:::tip Two ways to import
`import Std.Math` lets you write `Math.Min(3, 7)`. `import opened Std.Math` lets you write just `Min(3, 7)`. The examples here sit inside a `module`, which is a good habit once a program has more than one part.
:::

@@svg shelf | The shelves you will visit most often.

## Handling failure: Std.Wrappers

Dafny has no exceptions. A step that can fail returns a `Result`, which is either `Success(value)` or `Failure(error)`. The operator `:-` unpacks a success and passes a failure straight back to your caller, much like `?` in Rust.

@@code std_result

:::say
var h :- Half(n); ~~ Let `h` be the value from `Half(n)`. If there isn't one, stop here and pass the failure on.
var x :- expect Half(10); ~~ Let `x` be the value from `Half(10)`. If there isn't one, stop the program.
:::

@@out std_result

`:- expect` is the impatient version. It stops the program if the step fails, so keep it for tests and small scripts. `Option` works the same way, with `Some(value)` and `None`.

## Everyday tools: collections, maths and strings

@@code std_seq

@@out std_seq

These functions come with useful contracts. After `Seq.Split` or `Seq.Filter`, the verifier knows facts about the result that you can build on.

## Machine integers: Std.BoundedInts

`int` is perfect for reasoning, and slower than a machine integer when it runs. `uint8`, `int32`, `uint64` and their relatives compile to native types. In return, you have to prove that nothing overflows.

@@code std_ints

@@err bad_overflow | Without the precondition, 200 + 100 wouldn't fit in a byte. Dafny makes you deal with that now.

@@quiz q_byte|yes|The conversion to `uint16` happens before the addition, so the largest possible result is 256. That fits easily.

## Borrowed proofs: Std.Arithmetic

Multiplication, division and remainders of variables are the hardest thing for the solver. The library has hundreds of lemmas about them. Here, two facts that you would want for page numbers and scaling take one line each:

@@code std_lemma

## Files and JSON

`Std.FileIO` reads and writes files, and returns a `Result` because disks can fail. You'll use it in the config reader, program 8 of chapter 15. `Std.JSON` turns JSON into a datatype and back:

@@code std_json

@@out std_json

## What else is there

| Module | Use it for |
|---|---|
| `Std.Collections.Seq` | `Map`, `Filter`, `FoldLeft`, `Split`, `Join`, `Reverse`, `MergeSortBy`, `IndexOfOption` |
| `Std.Collections.Set`, `.Map` | sizes of sets, safe lookups, merging maps |
| `Std.Strings` | numbers to text and back |
| `Std.Math` | `Min`, `Max`, `Abs` |
| `Std.Relations` | words such as `TotalOrdering` and `SortedBy` |
| `Std.Unicode` | UTF-8 and UTF-16 |
| `Std.Base64` | encoding and decoding |
| `Std.Parsers` | building parsers from small pieces |
| `Std.DynamicArray` | a growable array (chapter 8) |
| `Std.Concurrent` | `MutableMap`, and other tools for sharing between threads |

@@ex Add up a line of CSV|Turn `"10,20,12"` into 42. A bad entry such as `x` should give a helpful `Failure`. `Seq.Split`, `Seq.MapWithResult` and `Seq.FoldLeft` do most of the work.|ex_csv
