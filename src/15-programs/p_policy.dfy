datatype Role = Viewer | Editor | Admin

datatype User = User(name: string, role: Role, suspended: bool)

datatype Doc = Doc(owner: string, locked: bool, isPublic: bool)

predicate Owns(u: User, d: Doc) {
  u.name == d.owner
}

predicate CanRead(u: User, d: Doc) {
  !u.suspended &&
  (d.isPublic || Owns(u, d) || !u.role.Viewer?)
}

predicate CanEdit(u: User, d: Doc) {
  !u.suspended &&
  (Owns(u, d) || !u.role.Viewer?) &&
  (d.locked ==> u.role.Admin?)
}

predicate CanDelete(u: User, d: Doc) {
  CanEdit(u, d) && (Owns(u, d) || u.role.Admin?)
}

// Each permission includes the smaller ones
lemma PermissionsNest(u: User, d: Doc)
  ensures CanDelete(u, d) ==> CanEdit(u, d)
  ensures CanEdit(u, d) ==> CanRead(u, d)
{
}

lemma SuspendedMeansOut(u: User, d: Doc)
  requires u.suspended
  ensures !CanRead(u, d)
  ensures !CanEdit(u, d)
  ensures !CanDelete(u, d)
{
}

lemma LockedIsForAdmins(u: User, d: Doc)
  requires d.locked && CanEdit(u, d)
  ensures u.role.Admin?
{
}

method Delete(u: User, d: Doc) returns (ok: bool)
  ensures ok <==> CanDelete(u, d)
{
  ok := CanDelete(u, d);   // the same rule, running
}

method Main() {
  var plan := Doc("Ana", false, true);
  var ana := User("Ana", Viewer, false);
  var leo := User("Leo", Editor, false);
  var a := Delete(ana, plan);
  var b := Delete(leo, plan);
  print "Ana: ", a, ", Leo: ", b, "\n";
}
