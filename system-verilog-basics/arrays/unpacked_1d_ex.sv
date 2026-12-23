/*
Declare a 1D unpacked array of 6 integers named readings (int readings [6];).
Inside initial begin, initialize readings in a single line using '{}  with: '{18, 42, 7, 55, 29, 14}.
Use a foreach (or for) loop to:
Print every element (readings[i] = value).
Calculate the sum of all elements.
Find the maximum and minimum values in the array.
Print the sum, max, and min after the loop finishes.
 */

module example;
    int readings [6];
    int sum ,max , min;
    initial
        begin
            readings = '{18, 42, 7, 55, 29, 14};
            sum = 0 ; 
            max = readings[0] ; 
            min = readings[0];
            for(int i = 0 ; i < 6 ; i ++)
                begin
                    $display("value[%0d] = %0d" , i , readings[i]);
                    if(readings[i]> max)
                        max = readings[i];
                    sum = sum + readings[i];
                    if(min > readings[i])
                        min = readings[i];
                end
              $display("SUM =  %0d MAX = %0d MIN = %0d" , sum , max , min);  
        end
endmodule 