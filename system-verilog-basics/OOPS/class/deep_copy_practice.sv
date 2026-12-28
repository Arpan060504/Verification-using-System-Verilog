/*
Write a SystemVerilog module tb_pkt; with:

Nested class Header:
Property: int id;
Method: function Header copy(); that creates a brand-new Header, copies this.id, and returns it.
Outer class Packet:
Properties: int data; and a nested handle Header hdr;
Constructor: function new(); that allocates hdr = new();
Method: function Packet copy(); that creates a brand-new Packet, copies this.data, deep copies this.hdr using .copy(), and returns it.
Inside initial begin ... end:
Create Packet drv_pkt, sb_pkt;
Build drv_pkt = new();, set drv_pkt.data = 100; and drv_pkt.hdr.id = 1;
Deep copy it into the scoreboard packet: sb_pkt = drv_pkt.copy();
Simulate the Driver injecting an error: change drv_pkt.data = 999; and drv_pkt.hdr.id = 99;
Print both drv_pkt and sb_pkt to prove the scoreboard's expected packet stayed safe!
*/
module tb_pkt;

    class Header;
        int id;
        function Header copy();
            Header h = new();
            h.id =  this.id;
            return h;
        endfunction
    endclass

    class Packet;
         int data;
         Header hdr;
         function new();
            hdr = new();
        endfunction

        function Packet copy();
            Packet p = new();
            p.data = this.data;
            p.hdr.id = this.hdr.id;
            return p ;
        endfunction
    endclass

 initial
 begin
    Packet drv_pkt, sb_pkt ;
    drv_pkt = new();
    drv_pkt.data = 100;
    drv_pkt.hdr.id = 1;

    sb_pkt = drv_pkt.copy;
    drv_pkt.data = 999;
    drv_pkt.hdr.id = 99;

    $display("drv_pkt : data = %d , id = %d" , drv_pkt.data , drv_pkt.hdr.id);
    $display("sb_pkt : data = %d , id = %d" , sb_pkt.data , sb_pkt.hdr.id);
 end   
endmodule