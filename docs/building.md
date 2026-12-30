# Building the book

The build script reads the chapter files in [`book/chapters/`](../book/chapters/) and the Dafny examples in [`src/`](../src/), and writes the finished page to [`index.html`](index.html) in this folder.

```sh
pip install markdown
python3 book/build.py           # uses saved Dafny results for unchanged files
python3 book/build.py --fresh   # runs every example through Dafny again (several minutes)
```

You need Python 3. Dafny 4.11 has to be on your path if you change or add an example, because the build then runs it. The build stops with an error if an example that should verify is rejected, or if one that should be rejected verifies.

## Chapter files

A chapter is Markdown. Its first line has the form `# number | title | one-line summary`. A line that starts with `@@` pulls something in:

| Macro | Shows |
| --- | --- |
| `@@code name` | the file `name.dfy`, with a "verified" or "rejected" badge |
| `@@fix bad\|good` | a broken and a fixed version, with Dafny's real error |
| `@@err name \| text` | a rejected example, its error and a comment |
| `@@out name`, `@@test name` | the output of `dafny run` or `dafny test` |
| `@@fn name \| text` | an "As a function" box |
| `@@quiz name\|yes or no\|explanation` | a "Will it verify?" question |
| `@@ex title\|task\|solution` | an exercise with a hidden solution |
| `@@svg name \| caption` | a diagram from [`book/svg.py`](../book/svg.py) |
| `@@widget name` | an interactive figure from [`book/widgets.json`](../book/widgets.json) |

A name is a file name without its folder and without `.dfy`, so every example needs a name of its own. `name#part` shows only the lines between `//@begin part` and `//@end` in that file.

Blocks that start with `:::tip Title` or `:::warn Title` and end with `:::` become coloured boxes. A block from `:::say` to `:::` becomes a "Read it aloud" box. Each of its lines has the form `code ~~ how to say it`.

## Other files

| File | What it is |
| --- | --- |
| [`book/template.html`](../book/template.html) | the page's styles and scripts, with places for the chapters |
| [`book/svg.py`](../book/svg.py) | the diagrams and the wreath on the cover |
| [`book/widgets.json`](../book/widgets.json) | the HTML of the interactive figures (their scripts are in the template) |
| [`book/dafny-cache.json`](../book/dafny-cache.json) | saved Dafny results, so unchanged examples are not run again |
