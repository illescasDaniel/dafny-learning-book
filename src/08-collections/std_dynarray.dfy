module Demo {
  import opened Std.DynamicArray

  method Main() {
    var todo := new DynamicArray<string>();
    todo.Push("write spec");        // grows by itself
    todo.Push("prove it");
    todo.Push("ship it");
    todo.Put(1, "prove it twice");  // change one in place
    todo.PopFast();                 // drop the last one

    assert todo.items == ["write spec", "prove it twice"];
    print todo.size, " items, the first is: ", todo.At(0), "\n";
  }
}
