module tb_dyn_arr;

  class Packet;
    rand int arr[];

    constraint arr_size {
      arr.size() == 10; 
    }

    constraint arr_even {
      foreach (arr[i])
        arr[i] % 2 == 0; 
    }
  endclass

  initial begin
    Packet p;
    p = new();

    if (p.randomize())
      $display("arr = %p", p.arr);
    else
      $display("Randomization failed!");
  end

endmodule
