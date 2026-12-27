/*
Write a SystemVerilog module named pkt_func_ps with two functions to analyze a variable-length packet payload.

1. Function 1: analyze_pkt
Lifetime: automatic (required since we are using const ref).
Return type: void.
Arguments:
input bit [7:0] header — packet header byte.
const ref bit [7:0] payload[] — dynamic array of payload bytes (read-only, no copy).
output bit [7:0] checksum — XOR of header and every byte in payload.
output int total_sum — arithmetic sum of all bytes in payload (do not include header).
2. Function 2: is_valid_pkt
Return type: bit (1 if valid, 0 if corrupted).
Arguments:
input bit [7:0] expected_cs
input bit [7:0] actual_cs
Logic: Returns 1 if expected_cs == actual_cs, otherwise 0.
3. Inside initial begin:
Declare:
bit [7:0] hdr = 8'hAA;
bit [7:0] data[];
bit [7:0] cs;
int sum;
Allocate and initialize data to '{8'h10, 8'h20, 8'h30, 8'h40}.
Call analyze_pkt(hdr, data, cs, sum);
Print cs (in hex %h) and sum (in decimal %0d).
Call is_valid_pkt(8'hEA, cs) inside an if statement and print PASS if it returns 1, or FAIL if it returns 0.
(Quick check: AA ^ 10 ^ 20 ^ 30 ^ 40 = EA, and 10+20+30+40 in decimal is 16+32+48+64 = 160.)
*/
module pkt_func_ps;
    function automatic void analyze_pkt(input bit [7:0] header ,
                                         const ref bit [7:0] payload[],
                                         output bit [7:0] checksum ,
                                         output int total_sum );
    
    checksum = header;
    total_sum = 0;  
    foreach(payload[i])       
    begin
        checksum = checksum  ^  payload[i] ;  
        total_sum = total_sum  +  payload[i] ;    
    end    
    endfunction

    function bit is_valid_pkt(input bit [7:0] expected_cs , input bit [7:0] actual_cs);
        if(expected_cs == actual_cs)
            return 1;
        else
            return 0;
    endfunction
        initial
        begin
            bit [7:0] hdr = 8'hAA;
            bit [7:0] data[];
            bit [7:0] cs;
            int sum;
            
            data = '{8'h10, 8'h20, 8'h30, 8'h40};
            analyze_pkt(hdr, data, cs, sum);
            $display("Print cs (in hex %h) and sum (in decimal %0d)" , cs , sum);
            if(is_valid_pkt(8'hEA, cs))
                $display("PASS");
            else
                $display("FAIL");
        end
endmodule