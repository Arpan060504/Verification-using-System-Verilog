module parameter_class;
  class packet #(parameter int width = 8);
    bit [width - 1:0] data;
    function void display();
      $display("width = %d , data = %h" , width , data);
    endfunction
  endclass
  
  initial
  begin
    packet #(16) p1;
    p1 = new();
    
    p1.data = 16'ha5cd;
    p1.display();
  end
endmodule
