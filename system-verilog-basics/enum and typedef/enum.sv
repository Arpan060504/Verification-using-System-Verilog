module ex;
  typedef enum {TRUE, FALSE} state_t;
  state_t e;

  initial begin
    e = TRUE;
    $display("e = %s (%0d)", e.name(), e);

    // Explicit type cast is required for integer assignment
    e = state_t'(7);
    $display("e = %s (%0d)", e.name(), e);

    e = FALSE;
    $display("e = %s (%0d)", e.name(), e);
  end
endmodule
