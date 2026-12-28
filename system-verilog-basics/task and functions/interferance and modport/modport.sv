// 1. Interface with modports (defines directions)
interface bus_if;
  logic [7:0] data;
  logic       valid;

  modport TX (output data, valid); // Transmitter drives
  modport RX (input  data, valid); // Receiver reads
endinterface

// 2. Modules use <interface>.<modport> <port_name>
module transmitter(bus_if.TX bus);
  initial begin
    bus.data  = 8'hAA;
    bus.valid = 1'b1;
  end
endmodule

module receiver(bus_if.RX bus);
  always_comb begin
    if (bus.valid)
      $display("RX received: %h", bus.data);
  end
endmodule

// 3. Top connects them using the same interface instance
module top;
  bus_if inf();
  transmitter u_tx(inf);
  receiver    u_rx(inf);
endmodule
