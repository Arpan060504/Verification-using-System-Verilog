module ex;
	
  function void increment2();
    int a , b ;
    a++;
    b++;
    $display("a = %0d", a);
    $display("b = %0d", b);
  endfunction
  
  function automatic void increment1 ();
    int a , b ;
    a++;
    b++;
    $display("a = %0d", a);
    $display("b = %0d", b);
  endfunction
  initial
    begin
      increment2();
      increment2();
      
      increment1();
      increment1();
    end
endmodule