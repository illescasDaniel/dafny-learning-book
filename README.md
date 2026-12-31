<p align="center"><img src="assets/icon.svg" alt="Learn Dafny icon: a laurel wreath around a check mark" width="96"></p>

# Learn Dafny

![License: MIT](https://img.shields.io/badge/license-MIT-green) ![Dafny 4.11](https://img.shields.io/badge/Dafny-4.11-2f8451) ![161 examples checked by Dafny](https://img.shields.io/badge/examples-161%20checked%20by%20Dafny-1f6a45)

An illustrated, book-length introduction to [Dafny](https://dafny.org), the programming language with a built-in proof checker. It assumes that you can already program and needs no maths beyond school. Its 18 chapters go from a first `ensures` to loop invariants, proofs by induction, functional programming, classes, the standard library and nine larger programs, with diagrams, interactive figures, quizzes and exercises along the way.

**Read it online: https://illescasdaniel.github.io/dafny-learning-book/**

<p align="center"><a href="https://illescasdaniel.github.io/dafny-learning-book/"><img src="assets/cover.png" alt="The cover of the book: the title Learn Dafny beside a laurel wreath whose 18 leaves are the chapters, around a check mark and the words 0 errors" width="720"></a></p>

## How it works

The book's text and its code are kept apart, and a build script puts them together. Every example is run through Dafny on the way, so the book can't claim that something verifies when it doesn't.

<p align="center"><img src="assets/workflow.svg" alt="The chapter text and the Dafny examples go into the build script, which runs every example through Dafny. If an example does not behave as the book says, the build stops. Otherwise it writes docs/index.html, which GitHub Pages serves." width="820"></p>

| Folder | Contents |
| --- | --- |
| [`docs/`](docs/) | The finished book, one self-contained `index.html`. GitHub Pages serves this folder. |
| [`src/`](src/) | All the Dafny examples, one folder per chapter. |
| [`book/chapters/`](book/chapters/) | The text of each chapter, in Markdown with a few macros. |
| [`book/`](book/) | The build script, the page template, the diagrams and the interactive figures. |
| [`assets/`](assets/) | Pictures for this README. |

## Quick start

To read the book, open the link above. Nothing needs installing.

To try the examples yourself, [install Dafny](https://dafny.org/latest/Installation) and run:

```sh
dafny verify src/05-loops/sumto.dfy
dafny run src/04-functions/bymethod.dfy
dafny run --standard-libraries src/14-library/std_seq.dfy
```

Examples that import `Std` need the `--standard-libraries` flag, as in the last line.

<details>
<summary>What the file names mean</summary>

Each example sits in the folder of the chapter where it first appears. The start of its name says what kind of example it is. The book shows the names without these prefixes.

| Name starts with | Meaning |
| --- | --- |
| `bad_` | Rejected by Dafny **on purpose**. The book shows the error. |
| `good_` | The fixed version of a `bad_` file. |
| `q_` | A "Will it verify?" quiz. Some of these are meant to fail. |
| `ex_` | The solution to an exercise. |
| `fn_` | An "As a function" version of a nearby example. |
| `fp_` | Functional programming (chapter 12). |
| `std_` | Uses the standard library. |
| `p_` | One of the larger programs (chapter 15). |
| `t_` | Testing (chapter 16). |

</details>

## Requirements and limits

- **Reading** needs only a browser. The page loads its fonts from Google Fonts and works without them.
- **Running the examples** needs Dafny. They were checked with Dafny 4.11.0 and no other version.
- **Rebuilding the book** needs Python 3 with the `markdown` package, and Dafny 4.11 if you change an example.
- The book is in English only.
- It was written with an AI model (see below). The code is machine-checked, and the prose is not, so mistakes can remain. Issues and corrections are welcome.

## Evaluation

On 2026-12-27, a full rebuild ran all 156 examples through Dafny 4.11.0. The 125 that should verify did, and the 31 that are wrong on purpose were rejected. Dafny checks the code against its contracts. It doesn't check that the explanations around the code are right, so two review passes read the whole text as well. Five more examples were added later and checked in the same way. Details and limits: [docs/evaluation.md](docs/evaluation.md).

## Tests

The build is the test. It stops with an error if an example that should verify is rejected, or if one that should be rejected verifies.

```sh
pip install markdown
python3 book/build.py           # uses saved Dafny results for unchanged files
python3 book/build.py --fresh   # runs every example through Dafny again (several minutes)
```

There is no continuous integration yet, so this check runs only when somebody runs it. How the chapter files and their macros work: [docs/building.md](docs/building.md).

## How it was made

The book was written with Claude, Anthropic's AI model, in conversation with Daniel Illescas, whose questions while reading shaped much of it.

## License

MIT, see [LICENSE](LICENSE). It covers the book's text, the code examples and the build files.
