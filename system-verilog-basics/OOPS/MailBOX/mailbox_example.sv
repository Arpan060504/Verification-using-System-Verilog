
class trans;
  reg [7:0] data;
  reg [3:0] addr;
endclass


class c1;
  trans t1;
  mailbox #(trans) mbox_c1;

  function new(mailbox #(trans) mbox_c1);
    this.mbox_c1 = mbox_c1;
  endfunction

  function void display();
    $display("Calling from C1");
  endfunction

  task run_c1;
    t1 = new();

    t1.data = 112;
    t1.addr = 2;

    mbox_c1.put(t1);

    $display("C1 sent data = %0d", t1.data);
  endtask

endclass


class c2;
  trans t2;
  mailbox #(trans) mbox_c2;

  function new(mailbox #(trans) mbox_c2);
    this.mbox_c2 = mbox_c2;
  endfunction

  function void display();
    $display("Calling from C2");
  endfunction

  task run_c2;
    mbox_c2.get(t2);

    $display("Received data by C2 from C1 = %0d", t2.data);
    $display("Received address by C2 from C1 = %0d", t2.addr);
  endtask

endclass


module top;

  mailbox #(trans) mbox_top = new();

  c1 c1_h;
  c2 c2_h;

  initial begin
    c1_h = new(mbox_top);
    c2_h = new(mbox_top);

    c1_h.display();
    c2_h.display();

    c1_h.run_c1();
    c2_h.run_c2();
  end

endmodule

