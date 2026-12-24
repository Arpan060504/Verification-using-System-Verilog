/*
Practice Question: Testbench Transaction Matrix

In a verification testbench, you receive variable-length burst transactions for 3 memory banks (bank 0, bank 1, bank 2).

Write a SystemVerilog module named dyn_2d_practice that does the following:

Declare a 2D dynamic array: int tx_data[][];
Allocate 3 rows (one per bank).
Allocate and populate each row with:
Bank 0 (tx_data[0]): '{10, 20} (2 elements)
Bank 1 (tx_data[1]): '{30, 40, 50} (3 elements)
Bank 2 (tx_data[2]): '{60, 70, 80, 90} (4 elements)
Use nested loops (tx_data.size() and tx_data[i].size()) to print each bank's contents and find the overall maximum value across the entire 2D array.
Resize Bank 0 to 4 elements without losing 10 and 20, assign tx_data[0][2] = 100 and tx_data[0][3] = 25, and print Bank 0's updated contents and new size.
Clear only Bank 1 (tx_data[1].delete();) and print both tx_data.size() and tx_data[1].size().
*/
module dyn_2d_practice;
  int tx_data[][];
  int max;

  initial begin
    tx_data = new[3];
    tx_data[0] = new[2];
    tx_data[1] = new[3];
    tx_data[2] = new[4];

    tx_data[0] = '{10, 20};
    tx_data[1] = '{30, 40, 50};
    tx_data[2] = '{60, 70, 80, 90};

    max = tx_data[0][0];
    for (int i = 0; i < tx_data.size(); i++) begin
      $display("Bank : %0d Data", i);
      for (int j = 0; j < tx_data[i].size(); j++) begin
        $display("%0d", tx_data[i][j]);
        if (tx_data[i][j] > max)
          max = tx_data[i][j];
      end
    end
    $display("Overall max = %0d", max);

    tx_data[0] = new[4](tx_data[0]);
    tx_data[0][2] = 100;
    tx_data[0][3] = 25;

    $display("Bank 0's updated size is %0d", tx_data[0].size());
    for (int j = 0; j < tx_data[0].size(); j++) begin
      $display("%0d", tx_data[0][j]);
    end

    tx_data[1].delete();
    $display("Bank's size is %0d and Bank 1's size is %0d", tx_data.size(), tx_data[1].size());
  end
endmodule
