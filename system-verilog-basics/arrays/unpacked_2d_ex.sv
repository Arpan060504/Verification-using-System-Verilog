/*
Write a SystemVerilog module named unpacked_2d_ex that does the following:

Declare a 2D unpacked array of int with 3 rows and 3 columns (int mat [3][3];).
Inside initial begin, initialize mat in a single line using nested '{}  with:
mat = '{
  '{1, 2, 3},
  '{4, 5, 6},
  '{7, 8, 9}
};
Use nested loops (or foreach (mat[i, j])) to:
Calculate and print the sum of each row (Row 0 sum = 6, Row 1 sum = 15, Row 2 sum = 24).
Calculate and print the sum of the main diagonal (mat[0][0] + mat[1][1] + mat[2][2] = 15).
*/
module ex;
  int mat [3][3];
  int row_sum, dia_sum;

  initial begin
    row_sum = 0;
    dia_sum = 0;
    mat = '{'{1, 2, 3}, '{4, 5, 6}, '{7, 8, 9}};

    for (int i = 0; i < 3; i++) begin
      row_sum = 0;
      for (int j = 0; j < 3; j++) begin
        row_sum = row_sum + mat[i][j];
        if (i == j)
          dia_sum = dia_sum + mat[i][i];
      end
      $display("sum of row %0d = %0d", i, row_sum);
    end

    $display("Sum of diagonal = %0d", dia_sum);
  end
endmodule
