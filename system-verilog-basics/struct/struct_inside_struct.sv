module ex;
  struct {
    int a;
    int b;
    struct {
      int m;
      int n;
    } p2;
  } p1;

  initial begin
    p1.a = 1;
    p1.b = 3;
    p1.p2.m = 8;
    p1.p2.n = 3;
    $display("struct = %p", p1);
  end
endmodule
