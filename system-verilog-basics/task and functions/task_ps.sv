/*
Write a SystemVerilog module named task_ps that does the following:

Declare bit clk = 0;, bit req = 0;, and bit [7:0] data_bus = 0;.
Generate a clock with always #5 clk = ~clk;.
Write an automatic task named send_byte that takes:
input bit [7:0] byte_val
input int wait_cycles
Inside send_byte:
Wait wait_cycles rising clock edges using repeat (wait_cycles) @(posedge clk);.
Set req <= 1'b1; and data_bus <= byte_val;.
Wait 1 more rising clock edge (@(posedge clk);).
De-assert req <= 1'b0;.
Inside initial begin:
Call send_byte(8'hA5, 2);
Print $time, req, and data_bus in hex (%h).
Call send_byte(8'h3C, 1);
Print $time, req, and data_bus in hex (%h).
Wait #10 and call $finish;.
*/
module task_ps;
  bit       clk = 0;
  bit       req = 0;
  bit [7:0] data_bus = 0;

  always #5 clk = ~clk;

  task automatic send_byte(input bit [7:0] byte_val, input int wait_cycles);
    repeat (wait_cycles) @(posedge clk);
    req      <= 1'b1;
    data_bus <= byte_val;

    @(posedge clk);
    req      <= 1'b0;
  endtask

  initial begin
    send_byte(8'hA5, 2);
    $display("[%0t] req = %b, data_bus = %h", $time, req, data_bus);

    send_byte(8'h3C, 1);
    $display("[%0t] req = %b, data_bus = %h", $time, req, data_bus);

    #10;
    $finish;
  end
endmodule
