module tb;

    int data;

    initial begin

        repeat (10) begin

            data = $urandom_range(50, 10);

            $display("Random data = %0d", data);

        end

        $finish;

    end

endmodule
