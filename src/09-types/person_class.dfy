class Person {
  const name: string     // set once, never changes
  var age: nat           // can change

  constructor (name: string, age: nat)
    ensures this.name == name && this.age == age
  {
    this.name := name;
    this.age := age;
  }

  predicate IsAdult()    // a function: it only looks
    reads this
  {
    age >= 18
  }

  method Birthday()      // a method: it changes the object
    modifies this
    ensures age == old(age) + 1
  {
    age := age + 1;
  }
}

method Main() {
  var leo := new Person("Leo", 17);
  leo.Birthday();        // the same leo, one year older
  assert leo.IsAdult();
  print leo.name, " is ", leo.age, "\n";
}
