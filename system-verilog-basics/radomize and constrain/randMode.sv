class test;

  rand bit [3:0] a;
  rand bit [3:0] b;

  constraint c1 {
    a inside {[1:10]};
    b inside {[1:10]};
  }

endclass


module tb;

  test t_h;

  initial begin
    t_h = new();

    // Both a and b are randomized
    repeat (3) begin
      t_h.randomize();
      $display("a = %0d, b = %0d", t_h.a, t_h.b);
    end

    // Disable randomization of a
    t_h.a.rand_mode(0);

    $display("\nRandomization of a disabled");

    repeat (3) begin
      t_h.randomize();
      $display("a = %0d, b = %0d", t_h.a, t_h.b);
    end

    // Enable randomization of a again
    t_h.a.rand_mode(1);

    $display("\nRandomization of a enabled");

    repeat (3) begin
      t_h.randomize();
      $display("a = %0d, b = %0d", t_h.a, t_h.b);
    end

    $finish;
  end

endmodule