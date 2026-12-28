module example;
  class c1;
    int a;
    int b;

    // Constructor: runs automatically when new() is called
    function new();
      $display("called from inside class new() function");
    endfunction

    // Regular method: runs only when explicitly called
    function void display();
      $display("called from inside class display() function");
    endfunction
  endclass

  initial begin
    c1 c1_h;
    c1_h = new();

    c1_h.a = 34;
    c1_h.b = 39;

    $display("c1_h.a = %0d, c1_h.b = %0d", c1_h.a, c1_h.b);
    c1_h.display();
  end
endmodule
