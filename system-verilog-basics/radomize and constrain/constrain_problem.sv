/*
Write a SystemVerilog module tb_axi_master; with the following:

1. Base Class: AxiPacket

Include these properties and rules:

id (bit [2:0]): Must cycle through all values 0–7 in random order without repeating until every value has been used once.
is_write (bit): Should be a write (1) about 70% of the time and a read (0) about 30% of the time.
addr (bit [7:0]):
Must be 4-byte aligned (i.e., divisible by 4, last two bits 00).
Allowed values are only 8'h00, 8'hFC, or the range [8'h20 : 8'h3C].
burst_len (bit [3:0]):
By default, keep it in [1 : 4].
Must be overridable later by an inline constraint (e.g., burst_len == 8) without causing a solver failure.
payload[] (dynamic array of bit [7:0]):
Its size must match burst_len.
If is_write == 1: all payload elements must be in [10 : 100] and no two elements can be equal (all unique).
If is_write == 0: every payload element must be 0.
strobe (bit [3:0]):
Must have no two consecutive 1s (for example, 4'b0101 is valid, 4'b0110 is invalid).
Callback (post_randomize):
Compute a non-rand property prev_addr so that on the next randomize() call, addr does not repeat the immediately previous addr.
Also print a clean one-line summary of the packet.

 */
 module tb_axi_master;
 endmodule 