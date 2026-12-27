module task_ex;
  bit       clk = 0;
  bit       wr_en;
  bit [7:0] addr;
  bit [7:0] wdata;

  always #5 clk = ~clk; // 10ns clock period

  // Task to drive a single synchronous write transaction
  task automatic drive_write(input bit [7:0] a, input bit [7:0] d);
    @(posedge clk);
    wr_en <= 1'b1;
    addr  <= a;
    wdata <= d;
    @(posedge clk);
    wr_en <= 1'b0;
  endtask

  initial begin
    wr_en = 0; addr = 0; wdata = 0;

    // Drive two back-to-back writes cleanly
    drive_write(8'h10, 8'hAA);
    $display("[%0t] Wrote addr=%h data=%h", $time, addr, wdata);

    drive_write(8'h20, 8'h55);
    $display("[%0t] Wrote addr=%h data=%h", $time, addr, wdata);

    #10 $finish;
  end
endmodule
