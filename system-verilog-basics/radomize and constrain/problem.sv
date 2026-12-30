/*
A base class BusTx with these properties:
id (bit [1:0]): Must cycle through 0, 1, 2, 3 in random order, hitting every ID once before repeating any of them.
is_write (bit): Should be a write (1) about 75% of the time and a read (0) about 25% of the time.
addr (bit [7:0]): Valid addresses are only 8'h00, 8'hFF, or anything in the range 8'h10 to 8'h1F.
data (bit [7:0]):
If is_write == 1, data must be in [1 : 100].
If is_write == 0, data must be 0.
burst_len (bit [3:0]): By default, keep it between 1 and 4—but make sure an inline constraint can change it to 12 later without causing a solver conflict.
A child class HighAddrTx extends BusTx:
Replace the parent's addr rule so that addr is only in [8'h80 : 8'h8F].
Inside initial begin ... end, run these 5 checks in order (and always check if randomize() succeeds!):
Randomize a BusTx object 4 times normally and print all fields.
Randomize it once with an inline override forcing burst_len == 12.
Lock data to 8'd55 and is_write to 1, then randomize once so addr, id, and burst_len still change while data and is_write stay frozen. (Re-enable them afterward.)
Turn off only the addr rule at runtime so addr can take any value 0x00–0xFF, and randomize once.
Randomize a HighAddrTx object 3 times and confirm addr stays in 8'h80–8'h8F.
*/

module ex;
  class BusTx;
    randc bit [1:0] id;
    rand  bit       is_write;
    rand  bit [7:0] addr;
    rand  bit [7:0] data;
    rand  bit [7:0] burst_len;

    constraint c_wr { is_write dist { 1 := 75, 0 := 25 }; }
    constraint c_addr { addr inside {8'h00, 8'hFF, [8'h10 : 8'h1F]}; }
    constraint condition {
      if (is_write == 1) data inside {[1 : 100]};
      else               data == 0;
    }
    constraint burst { soft burst_len inside {[1:4]}; }
  endclass

  class HighAddrTx extends BusTx;
    constraint c_addr { addr inside {[8'h80 : 8'h8F]}; }
  endclass

  initial begin
    BusTx      bus_handle;
    HighAddrTx high_handle;

    bus_handle  = new();
    high_handle = new();

    $display("--- Normal BusTx ---");
    repeat (4) begin
      if (bus_handle.randomize())
        $display("id : %0d | is_write = %0b | addr = %02h | data = %0d | burst_len = %0d",
                 bus_handle.id, bus_handle.is_write, bus_handle.addr,
                 bus_handle.data, bus_handle.burst_len);
      else
        $display("Randomization failed!");
    end

    $display("\n--- Inline override ---");
    if (bus_handle.randomize() with {
      burst_len == 12;
      data      == 8'd55;
      is_write  == 1;
    })
      $display("id : %0d | is_write = %0b | addr = %02h | data = %0d | burst_len = %0d",
               bus_handle.id, bus_handle.is_write, bus_handle.addr,
               bus_handle.data, bus_handle.burst_len);
    else
      $display("Randomization failed!");

    $display("\n--- HighAddrTx ---");
    repeat (4) begin
      if (high_handle.randomize())
        $display("id : %0d | is_write = %0b | addr = %02h | data = %0d | burst_len = %0d",
                 high_handle.id, high_handle.is_write, high_handle.addr,
                 high_handle.data, high_handle.burst_len);
      else
        $display("Randomization failed!");
    end
  end
endmodule
