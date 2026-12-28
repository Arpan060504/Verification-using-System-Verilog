class shallow_copy;

    int data;

    function new(int value);
        data = value;
    endfunction

endclass


module tb;

    shallow_copy t1_h, t2_h;

    initial begin

        t1_h = new(20);

        // Create a new object by copying t1_h
        t2_h = new t1_h;

        // Modify the new object's data
        t2_h.data = 30;

        $display("t1_h.data = %0d", t1_h.data);
        $display("t2_h.data = %0d", t2_h.data);

    end

endmodule