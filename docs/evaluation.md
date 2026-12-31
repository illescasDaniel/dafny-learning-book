# Evaluation

What was checked, how, and what was not.

## Machine check of the code examples

| | |
| --- | --- |
| Date | 2026-12-27 |
| Tool | Dafny 4.11.0 (`dafny verify`, `dafny run`, `dafny test`), with its bundled standard library |
| Command | `python3 book/build.py --fresh` |
| What it covers | the 156 examples in [`src/`](../src/) that the book shows, as they stood in commit `f866acd` (since then, only comments in `witness.dfy` have changed, and it was checked again) |
| Result | 125 verified as the book says, and 31 were rejected as the book says |

Five examples were added later, and each was checked with the same Dafny version on the day it was added:

- 2026-12-29: `src/03-contracts/taken_from.dfy`
- 2026-12-31: `fp_requires.dfy`, `fp_readsarrow.dfy`, `bad_norequires.dfy` and `bad_callzero.dfy` in `src/12-functional/`

That makes 161 examples, of which 128 verify and 33 are rejected on purpose. The reviews below did not cover the text about them, or the "Read it aloud" boxes and the longer explanation of `:|` in chapter 10, which were added on 2026-12-30.

The rejected examples are wrong on purpose. They are the `bad_` files and some of the `q_` quiz files, and the book shows Dafny's real message for each. The build also runs every example whose output the book prints, and compares nothing by hand: the output in the book is what Dafny produced.

Saved results are in [`book/dafny-cache.json`](../book/dafny-cache.json). A normal build reuses them for files that have not changed.

## Review of the text

Two review passes by a separate AI reviewer read all 18 chapters on 2026-12-27 and tested doubtful claims by running Dafny. The first found three factual errors and several teaching gaps. The second, after more material was added, found three more errors. All confirmed findings were fixed. These reviews are not a score, and they were not done by a human expert.

## Limits

- "Verified" means that Dafny accepted the code against the contract written in the file. It does not mean that the contract says what was intended, or that the explanation beside it is right.
- Only Dafny 4.11.0 was used. Other versions may accept or reject some examples differently, and may word their messages differently.
- The Python and C# fragments in chapters 4, 5, 12, 16 and 17 were produced or run once by hand. The build does not re-check them.
- The interactive figures were clicked through by script in desktop Chrome at phone and desktop widths. They were not tested on real phones or in other browsers.
- The installation steps in chapter 1 were not tested on a fresh machine.
- No human expert in Dafny has reviewed the book.
