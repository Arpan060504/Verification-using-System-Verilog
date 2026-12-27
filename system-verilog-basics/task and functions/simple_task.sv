module simple_task;
  bit [7:0] data_bus = 0;

  task automatic send_data(input bit [7:0] val, input int delay_ns);
    #(delay_ns);        // 1. Pause for delay_ns
    data_bus = val;     // 2. Put the value on the bus
    $display("[%0t] Sent %h", $time, data_bus);
  endtask

  initial begin
    send_data(8'hA5, 10); // Runs at t = 10
    send_data(8'h3C, 20); // Runs at t = 30 (10 + 20)
    $finish;
  end
endmodule
