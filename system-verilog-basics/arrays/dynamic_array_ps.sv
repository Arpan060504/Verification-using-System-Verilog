/*Write a SystemVerilog module named pkt_dyn_ex that does the following:

Define a typedef struct named packet_t containing:
bit [7:0] header;
bit [7:0] payload[];  (a dynamic array of bytes—the payload length can vary per packet!)
bit [7:0] checksum;   (we will compute this as the XOR of header and all bytes in payload)
Inside initial begin, declare a variable packet_t pkt;.
Build Packet 1 (initial 4-byte payload):
Set pkt.header = 8'hAA;
Allocate pkt.payload to hold 4 bytes and fill it with: '{8'h11, 8'h22, 8'h33, 8'h44}.
Compute pkt.checksum by XOR-ing pkt.header with every byte in pkt.payload.
Print the packet header, payload size (pkt.payload.size()), payload contents, and checksum in hex (%h).
Simulate a "Burst Extension" (resize while keeping data):
Resize pkt.payload to 6 bytes without losing the first 4 bytes.
Add two new bytes: pkt.payload[4] = 8'h55; and pkt.payload[5] = 8'h66;.
Recompute pkt.checksum for the new 6-byte payload and print the updated packet details.
Clean up for the next transaction:
Call pkt.payload.delete(); and print the final payload size to confirm it is 0.
*/
module pkt_dyn_ex;
  typedef struct {
    bit [7:0] header;
    bit [7:0] payload[];
    bit [7:0] checksum;
  } packet_t;

  packet_t pkt;

  initial begin

    pkt.header  = 8'hAA;
    pkt.payload = new[4];
    pkt.payload = '{8'h11, 8'h22, 8'h33, 8'h44};

    pkt.checksum = pkt.header;
    for (int i = 0; i < pkt.payload.size(); i++)
      pkt.checksum = pkt.checksum ^ pkt.payload[i];

    $display("--- Packet 1 ---");
    $display("Header   : %h", pkt.header);
    $display("Size     : %0d", pkt.payload.size());
    $display("Payload  : %p", pkt.payload);
    $display("Checksum : %h", pkt.checksum);

    // --- Extended Packet (resize to 6 bytes, preserving old data) ---
    pkt.payload    = new[6](pkt.payload);
    pkt.payload[4] = 8'h55;
    pkt.payload[5] = 8'h66;

    pkt.checksum = pkt.header;
    for (int i = 0; i < pkt.payload.size(); i++)
      pkt.checksum = pkt.checksum ^ pkt.payload[i];

    $display("\n--- Extended Packet ---");
    $display("Header   : %h", pkt.header);
    $display("Size     : %0d", pkt.payload.size());
    $display("Payload  : %p", pkt.payload);
    $display("Checksum : %h", pkt.checksum);

    // --- Cleanup ---
    pkt.payload.delete();
    $display("\n--- After Delete ---");
    $display("Size     : %0d", pkt.payload.size());
  end
endmodule
