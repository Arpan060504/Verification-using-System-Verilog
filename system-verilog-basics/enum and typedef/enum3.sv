/*Write a SystemVerilog module named traffic_test that does the following:

Define an enum named light_t with three states: RED, YELLOW, and GREEN.
Define a typedef struct named signal_t with two members:
light_t color;
int     duration; (in seconds)
Inside initial begin, create a variable s of type signal_t.
Start with s.color = RED and s.duration = 30.
Use a loop and the built-in enum methods (num(), next(), name()) to cycle through all 3 states and print each state's name, integer value, and duration:
RED → 30 s
YELLOW → 5 s
GREEN → 25 s
Finally, after the loop finishes, verify whether the current state wrapped back around to RED and print
 "Cycle complete!" if it did. */
 module traffic_test;
    typedef enum {RED  , YELLOW , GREEN}light_t;
    typedef struct{
    int duration ; 
    light_t color;
    } signal_t;

    signal_t s;

    initial
    begin
                s.color = RED;

        for(int i = 0 ; i < s.color.num() ; i ++)
            begin
                    case (s.color)
                        RED :   s.duration = 30;
                        YELLOW: s.duration = 5;
                        GREEN:  s.duration = 25;
                    
                        default : s.duration = 0 ;
                    endcase
                    $display("%s , (%0d) , duration = %0d",s.color.name(), s.color, s.duration);
                    s.color = s.color.next();
            end
            if(s.color == RED)
                    $display("TASK Complete");    
    end
 endmodule
