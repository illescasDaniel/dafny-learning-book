datatype Person = Person(name: string, age: nat)

method Main() {
  var ana := Person("Ana", 31);
  print ana.name, " is ", ana.age, "\n";

  var older := ana.(age := 32);         // a copy with one change
  assert ana.age == 31;                 // ana herself never changes
  assert ana == Person("Ana", 31);      // compared by contents
}
