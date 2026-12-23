/*Declare a 2D packed array named pkt of 4 bytes (logic [3:0][7:0] pkt;).
Inside initial begin, assign the entire 32-bit value 32'hDE_AD_BE_EF to pkt in a single line.
Print each byte individually using %h:
Byte 3 (pkt[3]): Header
Byte 2 (pkt[2]): Address
Byte 1 (pkt[1]): Data
Byte 0 (pkt[0]): Footer
Compute the even parity bit of the Data byte (pkt[1]) using the reduction XOR operator (^pkt[1]).
Swap the Address (pkt[2]) and Data (pkt[1]) bytes in place (or store into a second logic [3:0][7:0] new_pkt;) and print the updated 32-bit packet (32'hDE_BE_AD_EF).
*/
module ex;
  logic [3:0][7:0] pkt;
  logic            parity;
  logic [7:0]      temp; // Used for whole-byte swap (or logic c for bit-by-bit)

  initial begin
    pkt = 32'hDE_AD_BE_EF;

    $display("Byte 3 (%h): Header",  pkt[3]);
    $display("Byte 2 (%h): Address", pkt[2]);
    $display("Byte 1 (%h): Data",    pkt[1]);
    $display("Byte 0 (%h): Footer",  pkt[0]);

    // Parity calculation (your loop works too, or simply use ^pkt[1])
    parity = ^pkt[1];
    $display("Even parity bit of Data byte (pkt[1]) is %b", parity);

    // Swap operation (whole byte in one go)
    temp   = pkt[1];
    pkt[1] = pkt[2];
    pkt[2] = temp;

    $display("------ updated 32-bit packet ------");
    $display("%h", pkt);
  end
endmodule
