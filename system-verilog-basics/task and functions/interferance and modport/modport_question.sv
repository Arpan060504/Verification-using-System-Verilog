/*
Write a SystemVerilog file with:

An interface named pkt_if:
Signals: logic [7:0] data; and logic valid;
3 modports:
PROD : output data, valid
CONS : input data, valid
MON  : input data, valid (read-only observer)
Three modules:
producer(pkt_if.PROD bus): In an initial block, drive bus.data = 8'h5A; and bus.valid = 1'b1;, wait #5, then set bus.valid = 1'b0;.
consumer(pkt_if.CONS bus): Use always_comb (or always @(*)) to print "[CONS] Received: %h" whenever bus.valid is 1.
monitor(pkt_if.MON bus): Use always @(bus.valid) to print "[MON] t=%0t | valid=%b | data=%h".
Module top:
Instantiate pkt_if inf();
Connect all three modules (producer, consumer, monitor) to inf.
 */
interface pkt_if;
  logic [7:0] data;
  logic       valid;

  modport PROD (output data, valid);
  modport CONS (input  data, valid);
  modport MON  (input  data, valid);
endinterface

module producer(pkt_if.PROD bus);
  initial begin
    bus.data  = 8'h5A;
    bus.valid = 1'b1;
    #5;
    bus.valid = 1'b0;
  end
endmodule

module consumer(pkt_if.CONS bus);
  always_comb begin
    if (bus.valid)
      $display("[CONS] Received: %h", bus.data);
  end
endmodule

module monitor(pkt_if.MON bus);
  always @(bus.valid)
    $display("[MON] t=%0t | valid=%b | data=%h", $time, bus.valid, bus.data);
endmodule

module top;
  pkt_if inf();

  producer u_prod(inf);
  consumer u_cons(inf);
  monitor  u_mon(inf);
endmodule
