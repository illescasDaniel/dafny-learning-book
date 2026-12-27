trait Animal {
  const legs: nat
  method Speak() returns (sound: string)
    ensures |sound| > 0
}

class Duck extends Animal {
  constructor () ensures legs == 2 { legs := 2; }
  method Speak() returns (sound: string)
    ensures |sound| > 0
  {
    return "Quack";
  }
}

method Main() {
  var d: Animal := new Duck();
  var s := d.Speak();
  print s, " on ", d.legs, " legs\n";
}
