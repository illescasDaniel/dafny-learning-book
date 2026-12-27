# Learn Dafny

An illustrated, book-length introduction to [Dafny](https://dafny.org), the programming language with a built-in proof checker. It assumes that you can already program, and needs no maths beyond school.

**Read it here: https://illescasdaniel.github.io/dafny-learning-book/**

The book has 18 chapters: syntax, contracts, loop invariants, termination, arrays, collections, your own types, proofs, functional programming, classes, the standard library, nine larger programs, testing and shipping. It comes with diagrams, small interactive figures, quizzes, and exercises with solutions.

Every code example was run through Dafny 4.11. Of the 156 examples in the book, 125 verify and 31 are wrong on purpose, to show what Dafny says about them.

## What is where

| Folder | Contents |
|---|---|
| `docs/` | The finished book, one self-contained `index.html`. GitHub Pages serves this folder. |
| `src/` | All the Dafny examples, one folder per chapter. |
| `book/chapters/` | The text of each chapter, in Markdown with a few macros. |
| `book/` | The build script, the page template, the diagrams and the interactive figures. |

## The code examples

Each example sits in the folder of the chapter where it first appears, for example `src/05-loops/sumto.dfy`. The start of a file name tells you what kind of example it is:

| Name starts with | Meaning |
|---|---|
| `bad_` | Rejected by Dafny **on purpose**. The book shows the error. |
| `good_` | The fixed version of a `bad_` file. |
| `q_` | A "Will it verify?" quiz. Some of these are meant to fail. |
| `ex_` | The solution to an exercise. |
| `fn_` | An "As a function" version of a nearby example. |
| `fp_` | Functional programming (chapter 12). |
| `std_` | Uses the standard library. |
| `p_` | One of the larger programs (chapter 15). |
| `t_` | Testing (chapter 16). |

The book shows the names without these prefixes.

To try one, [install Dafny](https://dafny.org/latest/Installation) and run:

```sh
dafny verify src/05-loops/sumto.dfy
dafny run src/04-functions/bymethod.dfy
dafny test src/16-testing/t_unit.dfy
```

Examples that import `Std` need one more flag:

```sh
dafny run --standard-libraries src/14-library/std_seq.dfy
```

A few files show only part of their code in the book. Lines such as `//@begin main` and `//@end` mark those parts.

## Rebuilding the book

You need Python 3 with the `markdown` package. To check changed examples, you also need Dafny 4.11 on your path.

```sh
pip install markdown
python3 book/build.py           # uses the saved Dafny results for unchanged files
python3 book/build.py --fresh   # runs every example through Dafny again (several minutes)
```

The build writes `docs/index.html`. It stops with an error if an example that should verify is rejected, or if one that should be rejected verifies. That check is what keeps the text and the code in step.

In a chapter file, a line that starts with `@@` pulls something in:

| Macro | Shows |
|---|---|
| `@@code name` | the file `name.dfy`, with a "verified" or "rejected" badge |
| `@@fix bad\|good` | a broken and a fixed version, with Dafny's real error |
| `@@err name \| text` | a rejected example, its error and a comment |
| `@@out name`, `@@test name` | the output of `dafny run` or `dafny test` |
| `@@fn name \| text` | an "As a function" box |
| `@@quiz name\|yes or no\|explanation` | a "Will it verify?" question |
| `@@ex title\|task\|solution` | an exercise with a hidden solution |
| `@@svg name \| caption` | a diagram from `book/svg.py` |
| `@@widget name` | an interactive figure from `book/widgets.json` |

## How it was made

The book was written with Claude, Anthropic's AI model, in conversation with Daniel Illescas, who asked the questions that shaped it. Claude ran each example through the Dafny verifier, and independent review passes checked the text. Mistakes can remain, so issues and corrections are welcome.

## License

[MIT](LICENSE). It covers the book's text, the code examples and the build files.
