typedef struct {
  int    street_no;
  string name;
  int    age;
} p;

module ex;
  p p1, p2;

  initial begin
    p1.street_no = 12;
    p1.name      = "SHAN";
    p1.age       = 26;

    p2.street_no = 95;
    p2.name      = "aRPAN";
    p2.age       = 29;

    $display("p1 = %p", p1);
    $display("p2 = %p", p2);

    if (p1.age == p2.age)
      $display("same age group");
    else
      $display("NOT same age group");
  end
endmodule
