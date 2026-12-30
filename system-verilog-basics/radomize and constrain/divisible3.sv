class test;

  rand bit [7:0] a;

  constraint c1 {
    a % 3 == 0;
  }

endclass


module tb;

  test t_h;

  initial begin
    t_h = new();

    repeat (10) begin
      if (t_h.randomize())
        $display("Random number = %0d", t_h.a);
      else
        $display("Randomization failed");
    end

    $finish;
  end

endmodule