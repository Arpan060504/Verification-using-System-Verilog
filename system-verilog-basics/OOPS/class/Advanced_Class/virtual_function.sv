/*
Write a SystemVerilog module tb_driver; with:

Abstract base class virtual class Driver;:
Property: int addr;
Pure virtual method: pure virtual task drive(); (no body!)
Child class ReadDriver extends Driver;:
Implements task drive(); that prints:
READ  from addr = <addr>
Child class WriteDriver extends Driver;:
Extra property: int data;
Implements task drive(); that prints:
WRITE to   addr = <addr>, data = <data>
Inside initial begin ... end:
Declare a base handle Driver d;
Create objects for ReadDriver r = new(); and WriteDriver w = new();
Set r.addr = 16;, w.addr = 32;, and w.data = 255;
Point d to r and call d.drive();
Point d to w and call d.drive();
*/
module tb_driver;
  virtual class Driver;
    int addr;
    pure virtual task drive();
  endclass

  class ReadDriver extends Driver;
    task drive();
      $display("READ  from addr = %0d", addr);
    endtask
  endclass

  class WriteDriver extends Driver; 
    int data;
    task drive();
      $display("WRITE to   addr = %0d, data = %0d", addr, data);
    endtask
  endclass

  initial begin
    Driver      d;
    ReadDriver  r;
    WriteDriver w; 
    r = new();
    w = new();

    r.addr = 16;
    w.addr = 32;
    w.data = 255;

    d = r;
    d.drive();

    d = w;
    d.drive();
  end
endmodule