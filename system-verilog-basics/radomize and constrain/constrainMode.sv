class test;

  rand bit [3:0] a;

  constraint c1 {
    a inside {[1:5]};
  }
  constraint c2 {
    a inside {[10:15]};
  }

endclass
module tb;

  test t_h;

  initial begin
    t_h = new();

    // Both constraints are enabled
    t_h.randomize();
    $display("a = %0d", t_h.a);

    // Disable constraint c1
    t_h.c1.constraint_mode(0);

    repeat (5) begin
      t_h.randomize();
      $display("After disabling c1: a = %0d", t_h.a);
    end

    // Enable constraint c1 again
    t_h.c1.constraint_mode(1);

    $finish;
  end
endmodule