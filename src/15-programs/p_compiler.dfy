//@begin expr
datatype Expr =
  | Num(n: int)
  | Var(name: string)
  | Add(l: Expr, r: Expr)
  | Mul(l: Expr, r: Expr)

type Env = string -> int

function Eval(e: Expr, env: Env): int {
  match e
  case Num(n) => n
  case Var(x) => env(x)
  case Add(l, r) => Eval(l, env) + Eval(r, env)
  case Mul(l, r) => Eval(l, env) * Eval(r, env)
}
//@end

//@begin opt
function Optimize(e: Expr): Expr {
  match e
  case Num(_) => e
  case Var(_) => e
  case Add(l, r) =>
    var l', r' := Optimize(l), Optimize(r);
    if l' == Num(0) then r'                       // 0 + x = x
    else if r' == Num(0) then l'                  // x + 0 = x
    else if l'.Num? && r'.Num? then Num(l'.n + r'.n)
    else Add(l', r')
  case Mul(l, r) =>
    var l', r' := Optimize(l), Optimize(r);
    if l' == Num(0) || r' == Num(0) then Num(0)   // 0 * x = 0
    else if l' == Num(1) then r'                  // 1 * x = x
    else if r' == Num(1) then l'                  // x * 1 = x
    else if l'.Num? && r'.Num? then Num(l'.n * r'.n)
    else Mul(l', r')
}

lemma OptimizeIsSafe(e: Expr, env: Env)
  ensures Eval(Optimize(e), env) == Eval(e, env)
{
  // Induction over the tree, and Dafny finds it alone
}
//@end

//@begin vm
datatype Instr = Push(n: int) | Load(name: string) | Plus | Times

function Compile(e: Expr): seq<Instr> {
  match e
  case Num(n) => [Push(n)]
  case Var(x) => [Load(x)]
  case Add(l, r) => Compile(l) + Compile(r) + [Plus]
  case Mul(l, r) => Compile(l) + Compile(r) + [Times]
}

function Step(i: Instr, st: seq<int>, env: Env): seq<int> {
  match i
  case Push(n) => [n] + st
  case Load(x) => [env(x)] + st
  case Plus => if |st| < 2 then [] else [st[1] + st[0]] + st[2..]
  case Times => if |st| < 2 then [] else [st[1] * st[0]] + st[2..]
}

function Run(code: seq<Instr>, st: seq<int>, env: Env): seq<int> {
  if |code| == 0 then st
  else Run(code[1..], Step(code[0], st, env), env)
}
//@end

//@begin correct
lemma RunConcat(a: seq<Instr>, b: seq<Instr>, st: seq<int>, env: Env)
  ensures Run(a + b, st, env) == Run(b, Run(a, st, env), env)
{
  if |a| == 0 {
    assert a + b == b;
  } else {
    assert (a + b)[1..] == a[1..] + b;
    RunConcat(a[1..], b, Step(a[0], st, env), env);
  }
}

// Running the compiled code leaves the right answer on the stack
lemma CompilerIsCorrect(e: Expr, st: seq<int>, env: Env)
  ensures Run(Compile(e), st, env) == [Eval(e, env)] + st
  decreases e, 1
{
  match e
  case Num(_) =>
  case Var(_) =>
  case Add(_, _) => TwoThenOp(e, Plus, st, env);
  case Mul(_, _) => TwoThenOp(e, Times, st, env);
}

lemma TwoThenOp(e: Expr, op: Instr, st: seq<int>, env: Env)
  requires e.Add? || e.Mul?
  ensures Run(Compile(e.l) + Compile(e.r) + [op], st, env)
       == Step(op, [Eval(e.r, env), Eval(e.l, env)] + st, env)
  decreases e, 0
{
  RunConcat(Compile(e.l) + Compile(e.r), [op], st, env);
  RunConcat(Compile(e.l), Compile(e.r), st, env);
  CompilerIsCorrect(e.l, st, env);
  CompilerIsCorrect(e.r, [Eval(e.l, env)] + st, env);
  assert [Eval(e.r, env)] + ([Eval(e.l, env)] + st)
      == [Eval(e.r, env), Eval(e.l, env)] + st;
}
//@end

//@begin main
method Main() {
  // (x * 1) + (2 * 3)
  var e := Add(Mul(Var("x"), Num(1)), Mul(Num(2), Num(3)));
  var env := name => if name == "x" then 36 else 0;
  var small := Optimize(e);
  print small, "\n";
  print Compile(small), "\n";
  print Run(Compile(small), [], env), "\n";
}
//@end
