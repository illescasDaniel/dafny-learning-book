# 5 | Loops and invariants | The one idea that takes practice. Once it clicks, most of Dafny follows.

Dafny can't run your loop to see what happens, because it might go round a million times, or a number of times that nobody knows yet. So it asks you for one sentence that is true **every time the loop reaches its top**. That sentence is the invariant.

## Watch one hold

This loop adds the numbers from 1 to `n`. The promise is that `total` ends up as `Sum(n)`.

@@code sumto

:::say
invariant 0 <= i <= n ~~ Every time we are at the top of the loop, `i` is between 0 and `n`.
invariant total == Sum(i) ~~ Every time we are at the top of the loop, `total` is the sum of the numbers from 1 to `i`.
:::

Step through it with `n = 6`. The staircase is `Sum(i)`, the maths. The bar underneath is `total`, the variable. The invariant says that they always match.

@@widget sum

At the end, `i` has reached `n`. Put that together with "`total == Sum(i)`" and you get "`total == Sum(n)`", which is exactly the promise.

@@fn fn_sumby | You can also merge the two, with the `by method` from chapter 4. The definition is on top and the loop is underneath, and the loop is exactly the same, invariants included. What goes away is the `ensures total == Sum(n)`: the loop now belongs to `Sum`, so Dafny demands that match by itself. Callers just write `Sum(n)`, in contracts and in running code, and never need to know that there is a loop. For a function as simple as this one, Dafny would have made the loop by itself, as you'll see further down.

## The three checks

Dafny never looks at individual trips round the loop. It checks three things, once each:

@@svg invariant | If the invariant is true at the start, and one trip can't break it, then it's true after any number of trips.

That is the whole trick. It works for zero trips and for a trillion.

## What Dafny forgets

Take the invariants away and the proof collapses:

@@fix bad_sumto|sumto

:::warn The golden rule of loops
After a loop, Dafny knows only two things about the variables the loop changed: the invariants hold, and the loop condition is false. Anything else you know about them, you have to say.
:::

Dafny does work out some simple numeric bounds by itself, so now and then a proof passes with less help than you expected.

## How to find an invariant

Try these in order. The first one works surprisingly often.

1. **Copy the postcondition and replace the end with "so far".** If you want `total == Sum(n)` at the end, ask for `total == Sum(i)` along the way.
2. **Say where the counter can be.** `0 <= i <= n`, with `<=` at the top, because `i` equals `n` when the loop stops.
3. **Say what hasn't changed yet.** If you are modifying a list in place, the part you haven't reached is still as it was.

Here is the first recipe on a different problem. The first `ensures` says that nothing in the sequence is bigger than `m`. The second says that `m` is one of its elements: `m in s` asks "is `m` in there somewhere?". For the first invariant, replace `|s|` by `i`. The second can stay exactly as it is, because it's already true after `m := s[0]`.

@@code findmax

A `for` loop looks after the counter's range for you, so recipe 2 isn't needed here.

:::warn Not `exists m :: m in s`
That looks similar and says something else. `exists m` introduces a **new** `m`, unrelated to the result, so it only claims that `s` contains something. A method that returned one **more** than the real maximum could pass: nothing in `s` is bigger, and `s` does contain something. If you already have the value, no `exists` is needed.
:::

@@fn fn_findmax | Two small things are new here: the result has a name, `m`, so that the contract can mention it, and `s[1..]` is the list without its first element. There is no loop, so there is no invariant. The recursive call does that job: Dafny uses the `ensures` of `MaxOf` for the shorter list, just as it used the invariant for the part already seen. The `assert` shows how the list is put back together. For a very long list, the loop is still the better choice when the program runs.

## Two ways to fail

The error message tells you which check failed, and that tells you what to fix.

@@err bad_inv_entry | "On entry" means it's false before the first trip. Here `i` starts at 0, and the invariant wants at least 1.

@@err bad_inv_keep | "Maintained" means one trip can break it. Here `i` goes from even to odd.

@@quiz q_loop|no|The loop does stop at 12, but you worked that out by running it in your head. Dafny knows only that `i` is at least 10 at the end. Add `invariant i <= 12 && i % 3 == 0` and it verifies, because 12 is the only multiple of 3 from 10 to 12.

## Do you need a loop at all?

Often you don't. In many languages, deep recursion is slow or crashes, so people reach for a loop out of habit. In Dafny, **simple recursion is compiled to a loop automatically**. It's on by default.

@@code factorial

@@out factorial

There's no invariant, no counter, and nothing extra to prove. Here is what Dafny writes when it translates `Factorial` to C# (tidied up a little):

```csharp
BigInteger Factorial(BigInteger n) {
  BigInteger accumulator = 1;
START:
  if (n == 0) return accumulator;
  accumulator = accumulator * n;
  n = n - 1;
  goto START;
}
```

Two kinds of recursion get this treatment:

- **Tail recursion.** The recursive call is the very last thing to happen, so there's nothing to come back for. `Gcd(b, a % b)` in the next chapter is one.
- **Almost tail recursion.** One simple operation is left to do afterwards, such as `n * ...` or `n + ...`. `Factorial` is this kind: it still has to multiply. Dafny adds the `accumulator` you see above, which does the multiplying on the way down, and that turns it into real tail recursion. Dafny's name for this is an "accumulating tail call".

`Sum` from the start of this chapter qualifies too, and `Sum(1_000_000)` runs without trouble.

It doesn't work when the result is needed for something more. `Fib` calls itself twice, and `MaxOf` compares the result before returning it. To find out about your own function, mark it `{:tailrecursion}`, and Dafny complains if it can't do it:

@@err bad_tailfib | Without the mark, `Fib` is still accepted. It just runs as ordinary recursion.

| Your function | What to do |
|---|---|
| One recursive call, then at most a simple `+` or `*` | leave it as recursion |
| Something more after the call, and the input can be large | carry the result in an extra argument (chapter 12 shows how, step by step), or use `by method` |
| Changes an array, prints, or reads a file | write a method with a loop |

So start with the function. Write a loop when you have a reason to.

@@ex Compute a power|`Power(b, e)` is defined by recursion, and you now know that Dafny could handle it well as it is. For practice with invariants, write a loop that computes it, and prove that the two agree. Use the first recipe.|ex_power
