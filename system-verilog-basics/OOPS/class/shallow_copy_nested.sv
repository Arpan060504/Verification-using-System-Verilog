module ex;

  class c1;
    int a;

    function void display(string s);
      $display("%s: value of a = %0d", s, a);
    endfunction
  endclass

  class c2;
    c1  c1_h;
    int b;

    function new();
      c1_h = new();
    endfunction

    function void display();
      $display("Inside c2 class: b = %0d, c1_h.a = %0d", b, c1_h.a);
    endfunction
  endclass

  initial begin
    c1 c1_h1, c1_h2;
    c2 c2_h1, c2_h2; // <-- Declare BOTH at the top (no duplicate)

    // --- Part 1: Shallow copy on flat class (c1) ---
    c1_h1 = new();
    c1_h1.a = 10;
    c1_h1.display("1st handle");

    c1_h2 = new c1_h1;       // Shallow copy (creates a NEW object)
    c1_h2.a = 20;

    c1_h1.display("1st handle");
    c1_h2.display("2nd handle");

    // --- Part 2: Shallow copy on nested class (c2) ---
    c2_h1 = new();
    c2_h1.b = 9;
    c2_h1.c1_h.a = 100;

    c2_h2 = new c2_h1;       // Shallow copy

    c2_h2.b = 50;            // Independent! Only changes c2_h2.b
    c2_h2.c1_h.a = 999;      // SHARED! Changes BOTH c2_h1.c1_h.a AND c2_h2.c1_h.a

    c2_h1.display();
    c2_h2.display();
  end

endmodule
