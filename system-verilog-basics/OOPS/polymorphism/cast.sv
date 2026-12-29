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

  initial begin
    parent p_h;
    child  c_h1, c_h2;

    c_h1 = new();

    // 1. Upcast: child -> parent (always legal)
    p_h = c_h1;

    // 2. Downcast: parent -> child (must use $cast, NOT c_h2 = p_h)
    $cast(c_h2, p_h);

    p_h.display();
    c_h2.display(); // Both point to the same child object
  end
endmodule