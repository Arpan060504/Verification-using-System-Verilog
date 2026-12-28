// 1. Interface holding the signal and the task
interface intf();
  logic [7:0] data;

  // Task defined inside the interface
  task automatic show_msg(input logic [7:0] d);
    data = d;
    $display("[TASK] Data updated to: %h", data);
  endtask

  // Modport for MASTER: NO 'import' -> CANNOT call show_msg()
  modport m (
    output data
  );

  // Modport for SLAVE: HAS 'import' -> CAN call show_msg()
  modport s (
    output data,
    import task show_msg(input logic [7:0] d)
  );
endinterface

// 2. Master module: cannot call show_msg(), must drive 'data' directly
module master(intf.m bus);
  initial begin
    bus.data = 8'hAA;
    $display("[MASTER] Set data directly to: %h", bus.data);

    // Uncommenting the line below causes a COMPILE ERROR:
    // bus.show_msg(8'hAA);
  end
endmodule

// 3. Slave module: allowed to call show_msg() because modport 's' imported it
module slave(intf.s bus);
  initial begin
    #1; // Wait briefly so master prints first
    bus.show_msg(8'h55);
  end
endmodule

// 4. Top module connecting everything
module top;
  intf inf();
  master u_m(inf);
  slave  u_s(inf);
endmodule
