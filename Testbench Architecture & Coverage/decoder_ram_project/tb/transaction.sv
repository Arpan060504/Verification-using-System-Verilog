class transaction;
    typedef enum {WRITE , READ} operation ;
    rand operation op;
    
    rand logic [6:0] addr;
    rand logic [7:0] wdata;
         logic [7:0] rdata;
         logic       valid;

    function new();
        op = WRITE;
        addr = 0;
        rdata = 0;
        wdata = 0;
        valid  = 0;
    endfunction

    function void print(string tag = "");
             $display("%0t : %s | op = %s address = %0h , wdata = %0h , rdata = %0h | Valid = %b",
                        $time, tag, op.name(), addr, wdata, rdata, valid);
    endfunction


endclass