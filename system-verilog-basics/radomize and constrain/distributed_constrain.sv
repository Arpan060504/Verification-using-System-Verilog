module tb_dist_easy;

  class Packet;
    rand bit [2:0] a;
    rand bit [2:0] b;

    // 1. ':=' -> Weight is per VALUE
    //    Value 0 gets weight 10
    //    Values 1, 2, 3 EACH get weight 20  (Total weight = 10 + 20 + 20 + 20 = 70)
    constraint c_eq {
      a dist { 0 := 10, [1:3] := 20 };
    }

    // 2. ':/' -> Weight is DIVIDED across the range
    //    Value 0 gets weight 10
    //    Values 1, 2, 3 SHARE weight 20 -> ~6.67 each  (Total weight = 10 + 20 = 30)
    constraint c_div {
      b dist { 0 :/ 10, [1:3] :/ 20 };
    }
  endclass

  initial begin
    Packet p;
    p = new();

    repeat (8) begin
      p.randomize();
      $display("a = %0d  |  b = %0d", p.a, p.b);
    end
  end

endmodule
