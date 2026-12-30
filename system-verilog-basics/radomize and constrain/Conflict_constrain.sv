class test;

  rand bit [3:0] a;

  constraint c1 {
    soft a inside {[2:5]};
  }

endclass


module tb;

  test t_h;

  initial begin
    t_h = new();

    // Default: prefer values 2 to 5
    repeat (3) begin
      t_h.randomize();
      $display("Default: a = %0d", t_h.a);
    end

    // Inline hard constraint overrides soft constraint
    repeat (3) begin
      t_h.randomize() with {
        a inside {[8:12]};
      };

      $display("Inline: a = %0d", t_h.a);
    end

    $finish;
  end

endmodule