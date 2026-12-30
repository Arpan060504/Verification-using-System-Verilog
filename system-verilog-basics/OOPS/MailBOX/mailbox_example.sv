module tb;

    mailbox mb;

    initial begin
        mb = new();

        fork
            // Producer thread
            begin
                #2;
                mb.put(100);
                $display("[%0t] Producer: Data sent = 100", $time);

                #2;
                mb.put(200);
                $display("[%0t] Producer: Data sent = 200", $time);
            end

            // Consumer thread
            begin
                int data;

                mb.get(data);
                $display("[%0t] Consumer: Data received = %0d",
                         $time, data);

                mb.get(data);
                $display("[%0t] Consumer: Data received = %0d",
                         $time, data);
            end
        join
    end

endmodule