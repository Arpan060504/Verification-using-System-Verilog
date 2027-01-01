class ram_generator;
  mailbox #(transaction) wr_mbox;      // Data to write driver
  mailbox #(transaction) rd_mbox;      // Data to read driver
  mailbox #(bit)         wr_done_mbox; // Ack from write driver

  int unsigned num_writes;
  int unsigned num_reads;

  function new(mailbox #(transaction) wr_mbox,
               mailbox #(transaction) rd_mbox,
               mailbox #(bit)         wr_done_mbox,
               int unsigned           num_writes = 10,
               int unsigned           num_reads  = 10);
    this.wr_mbox      = wr_mbox;
    this.rd_mbox      = rd_mbox;
    this.wr_done_mbox = wr_done_mbox;
    this.num_writes   = num_writes;
    this.num_reads    = num_reads;
  endfunction

  task run();
    transaction trans;
    logic [6:0] written_addr[];
    bit         token;

    written_addr = new[num_writes];

    // Phase 1: Random writes
    for (int i = 0; i < num_writes; i++) begin
      trans = new();
      if (!trans.randomize() with { op == WRITE; })
        $display("[GEN] Write randomization failed");

      written_addr[i] = trans.addr;
      wr_mbox.put(trans);
      trans.print("GEN-WR");
    end

    // Wait until write driver acknowledges all writes are complete
    for (int i = 0; i < num_writes; i++) begin
      wr_done_mbox.get(token);
    end

    // Phase 2 : Directed reads of every address we just wrote
    for (int i = 0; i < num_writes; i++) begin
      trans      = new();
      trans.op   = READ;
      trans.addr = written_addr[i];
      rd_mbox.put(trans);
      trans.print("GEN-DRD");
    end

  endtask
endclass
