module tb;

  bit [3:0] a;
  bit [3:0] b;

  initial begin

    repeat (5) begin

      if (std::randomize(a, b) with {
        a inside {[2:5]};
        b inside {[10:15]};
      })
        $display("a = %0d, b = %0d", a, b);
      else
        $display("Randomization failed");

    end

    $finish;
  end

endmodule