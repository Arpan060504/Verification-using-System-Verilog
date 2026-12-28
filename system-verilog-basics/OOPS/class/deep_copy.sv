module ex;

  class c1;
    int a;

    // 1. Add a copy() method inside the nested class too
    function c1 copy();
      copy = new();
      copy.a = this.a;
    endfunction
  endclass

  class c2;
    c1  c1_h;
    int b;

    function new();
      c1_h = new();
    endfunction

    // 2. Deep copy method: allocates a new c2 AND a new c1 inside it
    function c2 copy();
      copy = new();             // Creates new c2 object (and calls new() -> allocates copy.c1_h)
      copy.b    = this.b;       // Copies primitive variable
      copy.c1_h = this.c1_h.copy(); // Deep copies the nested c1 object!
    endfunction

    function void display(string s);
      $display("%s -> b = %0d, c1_h.a = %0d", s, b, c1_h.a);
    endfunction
  endclass

  initial begin
    c2 c2_h1, c2_h2;

    c2_h1 = new();
    c2_h1.b = 9;
    c2_h1.c1_h.a = 100;

    // Perform DEEP COPY
    c2_h2 = c2_h1.copy();

    // Modify BOTH b and nested c1_h.a via c2_h2
    c2_h2.b      = 50;
    c2_h2.c1_h.a = 999;

    // Original c2_h1 is completely UNTOUCHED!
    c2_h1.display("c2_h1 (original)");
    c2_h2.display("c2_h2 (deep copy)");
  end

endmodule
