datatype Person = Person(name: string, age: nat) {
  predicate IsAdult() {
    age >= 18
  }

  function Greeting(): string {
    "Hi, " + name
  }

  function Birthday(): Person {    // returns a NEW person
    this.(age := age + 1)
  }
}

method Main() {
  var leo := Person("Leo", 17);
  var next := leo.Birthday();
  assert !leo.IsAdult() && next.IsAdult();
  print next.Greeting(), ", you are ", next.age, "\n";
}
