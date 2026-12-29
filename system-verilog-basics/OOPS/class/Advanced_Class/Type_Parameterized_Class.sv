module tb_param_type;

  class Box #(type T = int); 
    T item;

    function void display(string name);
      $display("%s -> item = %p", name, item);
    endfunction
  endclass

  initial begin
    Box #(int)    b_int = new();
    Box #(string) b_str = new();

    b_int.item = 42;
    b_str.item = "hello";

    b_int.display("b_int");
    b_str.display("b_str");
  end

endmodule
