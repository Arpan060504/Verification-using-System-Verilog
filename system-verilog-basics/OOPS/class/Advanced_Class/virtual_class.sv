module ex;
virtual class BasePacket;
  int addr;
  int data;
endclass

initial begin
  BasePacket bp;
  bp = new(); // COMPILE ERROR! Cannot instantiate a virtual class directly.
end
endmodule
