class packet;

  rand bit [3:0] id;
  rand bit [7:0] data;

  function void pre_randomize();
    $display("\n--- Randomization starting ---");
  endfunction

  function void post_randomize();
    $display("--- Randomization completed ---");
  endfunction

endclass


module tb;

  packet p_h;

  initial begin
    p_h = new();

    repeat (5) begin
      if (p_h.randomize()) begin
        $display("Packet ID   = %0d", p_h.id);
        $display("Packet Data = %0d", p_h.data);
      end
      else begin
        $display("Randomization failed");
      end
    end

    $finish;
  end

endmodule