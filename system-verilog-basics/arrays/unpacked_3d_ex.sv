/*
Write a SystemVerilog module named unpacked_3d_ex that does the following:

Declare a 3D unpacked array representing 2 frames, each with 2 rows and 3 pixels:
int frames [2][2][3];
Inside initial begin, populate frames using nested loops with the formula:
frames[f][r][c] = (f * 100) + (r * 10) + c;
(So Frame 0 Row 0 is {0, 1, 2}, Frame 1 Row 1 is {110, 111, 112}, etc.)
Loop through the 3D array and:
Print every element in the format: frames[f][r][c] = value.
Find and print the total sum of Frame 1 only (where f == 1).
*/
module unpacked_3d_ex;
  int frames [2][2][3];
  int sum;

  initial begin
    sum = 0;

    for (int f = 0; f < 2; f++)
      for (int r = 0; r < 2; r++)
        for (int c = 0; c < 3; c++) begin
          frames[f][r][c] = (f * 100) + (r * 10) + c;
          $display("frames[%0d][%0d][%0d] = %0d", f, r, c, frames[f][r][c]);
          if (f == 1)
            sum = sum + frames[f][r][c];
        end

    $display("sum of Frame 1 = %0d", sum);
  end
endmodule
