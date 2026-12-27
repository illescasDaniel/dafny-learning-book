# 1 | Why prove a program? | Tests check the inputs you thought of. A proof covers the ones you didn't.

Suppose you write a function that returns the absolute value of a number. You test it with 5, with -5 and with 0. It passes, you ship it, and you are fairly sure it works.

Dafny lets you be completely sure. You write down what the function promises, and a program called the **verifier** checks that the promise holds for every possible input. If it can't, you get an error in your editor, as you would for a type mistake.

## Tests are dots, proofs are paint

Each square below is one possible input. One of them hides a bug. Run some tests and see how long it takes to hit it, then press the other button.

@@widget dots

Real input spaces are far bigger than 240 squares. A function that takes two 64-bit integers has 2<sup>128</sup> inputs, so testing them all is hopeless. Proof works because it reasons about the code, in the same way that algebra tells you about all numbers without trying each one.

## Your first proof

Here is a complete Dafny program. The two `ensures` lines are the promise.

@@code first_abs

@@out first_abs

Now break it. This version forgets about negative numbers, and Dafny refuses it:

@@fix bad_abs|first_abs

Notice what happened: nobody ran anything. The verifier read the code, saw that `x` could be negative, and told you which promise was in danger and on which line.

:::tip The colour code in this book
<span class="k-s">Yellow</span> words such as `ensures` are talking to the verifier. They are checked, then removed, and cost nothing when the program runs. <span class="k-k">Green</span> words such as `if` and `return` are ordinary code that ends up in the final program. <span class="k-t">Blue</span> words are types.
:::

## What happens when you press save

@@svg pipeline | Your file goes to the verifier first. Only code that passes is translated into another language and run.

Dafny turns your code and its promises into logical formulas, using an intermediate language called Boogie. A solver called **Z3** then hunts for a counterexample. If it can show that none exists, your code is verified. After that, Dafny can translate it to C#, Java, JavaScript, Go or Python, so verified code can live inside a normal project.

This isn't only for toy examples. Amazon spent four years building a new version of the AWS authorization engine in Dafny. That engine is [called more than a billion times per second](https://cdn.amazon.science/bb/40/22ac44f84f6d8eb625ac9666a00f/formally-verified-cloud-scale-authorization.pdf).

## Set it up

The easiest way is Visual Studio Code:

1. Install VS Code. On macOS or Linux, also install the .NET 8 SDK.
2. Add the extension named **Dafny**, published by dafny-lang. The quick way is to press `Ctrl+P` (`Cmd+P` on a Mac) and enter `ext install dafny-lang.ide-vscode`.
3. Create a file called `hello.dfy`. The extension offers to download Dafny for you.

It then checks your code as you type and marks each line in the margin, green for proved and red for not proved. That quick loop is the best way to learn, so keep it open while you read.

Prefer a terminal? With .NET installed, this gets you the command-line tool. It also needs the Z3 solver on your path, which the editor download and the [release packages](https://github.com/dafny-lang/dafny/releases) already include.

```sh
dotnet tool install --global dafny
```

| Command | What it does |
|---|---|
| `dafny verify abs.dfy` | Check the proofs |
| `dafny run abs.dfy` | Check, compile and run |
| `dafny build abs.dfy` | Check and produce a program or library |
| `dafny test abs.dfy` | Run the methods marked as tests |
| `dafny format abs.dfy` | Tidy the layout |

@@ex Say hello|Create `hello.dfy` with a `Main` method that prints a greeting, and run it. Then add the line `assert 1 + 1 == 3;` and look at what the verifier says.|hello
