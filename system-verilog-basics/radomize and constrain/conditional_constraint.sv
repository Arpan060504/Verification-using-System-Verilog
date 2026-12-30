class test;

  rand bit mode;
  rand bit [3:0] a;

  constraint c1 {
    if (mode == 0)
      a inside {[1:5]};
    else
      a inside {[10:15]};
  }

endclass


module tb;

  test t_h;

  initial begin
    t_h = new();

    repeat (10) begin
      if (t_h.randomize())
        $display("mode = %0d, a = %0d",
                 t_h.mode, t_h.a);
      else
        $display("Randomization failed");
    end

    $finish;
  end

endmodule