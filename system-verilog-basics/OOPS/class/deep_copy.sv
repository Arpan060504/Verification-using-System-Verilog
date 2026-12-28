module wallet_example;

  // --- Small class: Wallet ---
  class Wallet;
    int cash;

    // Recipe to clone a Wallet
    function Wallet copy();
      Wallet w_new = new();   // 1. Make a brand-new empty Wallet
      w_new.cash = this.cash; // 2. Put the same cash amount into it
      return w_new;           // 3. Hand back the brand-new Wallet
    endfunction
  endclass

  // --- Big class: Backpack (contains a Wallet inside it) ---
  class Backpack;
    int    bottle;
    Wallet w;                 // Nested object handle

    // Constructor: whenever you buy a Backpack, give it a Wallet
    function new();
      w = new();
    endfunction

    // Recipe to clone a Backpack (AND its Wallet)
    function Backpack copy();
      Backpack bp_new = new();        // 1. Make a brand-new Backpack
      bp_new.bottle   = this.bottle;  // 2. Copy the simple number
      bp_new.w        = this.w.copy();// 3. Clone the Wallet too!
      return bp_new;                  // 4. Hand back the brand-new Backpack
    endfunction
  endclass

  // --- Test ---
  initial begin
    Backpack bp1, bp2;

    bp1 = new();
    bp1.bottle = 1;
    bp1.w.cash = 500;

    // Deep copy: bp2 is now 100% independent of bp1
    bp2 = bp1.copy();

    // Change everything in bp2
    bp2.bottle = 2;
    bp2.w.cash = 0;

    // Check both!
    $display("bp1 -> bottle = %0d, cash = %0d", bp1.bottle, bp1.w.cash);
    $display("bp2 -> bottle = %0d, cash = %0d", bp2.bottle, bp2.w.cash);
  end

endmodule
