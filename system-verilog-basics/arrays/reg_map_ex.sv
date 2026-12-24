/*
Write a SystemVerilog module named reg_map_ex that does the following:

Declare an associative array with string keys and int values: int regs[string];
Store 3 register entries:
"CTRL" → 32'h0001
"STATUS" → 32'h000F
"ADDR" → 32'h1000
Check if "DATA" exists using .exists("DATA"). If it does not exist, print "DATA register not written yet".
Loop through all stored entries (using foreach (regs[k]) or first()/next()) and print each register name and its value in hex (%h).
Delete "STATUS" using regs.delete("STATUS"); and print the new total number of entries using regs.num().
*/
module reg_map_ex;
    int regs[string];
    string idx;
    initial
        begin
            regs["CTRL"]=32'h0001;
            regs["STATUS"]=32'h000F;
            regs["ADDR"]=32'h1000;

            if(regs.exists("DATA"))
                $display("DATA register exist");
            else
                $display("DATA register not written yet");
            if(regs.first(idx))
                begin
                    do
                        begin
                            display("register name %s | value = %h" , idx , regs[idx]);
                        end while(regs.next(idx))
                end
            regs.delete("STATUS");

            $display("Updated size of regs[] is %0d" , regs.size());
            foreach(regs[i])
                $display("%h" , regs[i]);
        end
endmodule