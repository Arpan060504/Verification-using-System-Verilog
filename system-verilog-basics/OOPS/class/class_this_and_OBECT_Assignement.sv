module example;
  class c1;
    int a;
    int b;

    // Constructor with parameter names matching the class properties
    function new(int a, int b);
      this.a = a; // this.a = class property, a = input argument
      this.b = b; // this.b = class property, b = input argument
    endfunction

    function void display();
      $display("inside the class display function");
    endfunction
  endclass

  initial begin
    c1 c1_h1, c1_h2;

    c1_h1 = new(13, 7); // object creation
    $display("[c1_h1] a = %0d, b = %0d", c1_h1.a, c1_h1.b);

    c1_h2 = c1_h1;      // handle copy: both handles point to the SAME object
    $display("[c1_h2] a = %0d, b = %0d", c1_h2.a, c1_h2.b);

    c1_h1.display();
  end
endmodule
