module ex;
  class parent;
    virtual task display;
      $display("displaying from parent class");
    endtask
  endclass
  
  class child extends parent;
    task display;
      $display("displaying from Child class");
    endtask
  endclass
  
  initial
  begin
    parent p_h;
    child c_h;
    
    p_h = new();
    c_h = new();
    
    p_h = c_h;
    
    p_h.display();
    
  end
endmodule