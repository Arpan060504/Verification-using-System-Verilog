module ex;
  typedef enum {RED, GREEN, BLUE, YELLOW} color_t;
  color_t c;

  initial begin
    $display("Total members : %0d", c.num());

    c = c.first();
    $display("First         : %s (%0d)", c.name(), c);

    c = c.next();
    $display("Next (1 step) : %s (%0d)", c.name(), c);

    c = c.next(2);
    $display("Next (2 steps): %s (%0d)", c.name(), c);

    c = c.prev();
    $display("Prev (1 step) : %s (%0d)", c.name(), c);

    c = c.last();
    $display("Last          : %s (%0d)", c.name(), c);

    // Loop through all enum values
    $display("\n--- All colors ---");
    c = c.first();
    repeat (c.num()) begin
      $display("%s = %0d", c.name(), c);
      c = c.next();
    end
  end
endmodule
