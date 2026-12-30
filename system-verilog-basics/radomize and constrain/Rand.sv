module top;
  class test;                  
    rand int a;
    constraint a_range { a>0 && a < 5; } 
  endclass

  initial begin
    test t_h;
    t_h = new();

    repeat (10) begin
      t_h.randomize();
      $display("a = %0d", t_h.a);
    end
  end
endmodule