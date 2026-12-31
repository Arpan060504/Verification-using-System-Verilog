module decoder_ram (
  input  logic       clk,
  input  logic       rst,   // Active-low async reset
  input  logic       we,
  input  logic       re,
  input  logic [6:0] addr,
  input  logic [7:0] wdata,
  output logic [7:0] rdata,
  output logic       valid
);

  logic [3:0] cs;
  logic [4:0] word_address;

  assign word_address = addr[4:0];

  assign cs[0] = (addr[6:5] == 2'b00);
  assign cs[1] = (addr[6:5] == 2'b01);
  assign cs[2] = (addr[6:5] == 2'b10);
  assign cs[3] = (addr[6:5] == 2'b11);

  logic [7:0] mem_block0 [0:31];
  logic [7:0] mem_block1 [0:31];
  logic [7:0] mem_block2 [0:31];
  logic [7:0] mem_block3 [0:31];

  integer i;

  // Write block
  always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
      for (i = 0; i <= 31; i = i + 1) begin
        mem_block0[i] <= 8'h00;
        mem_block1[i] <= 8'h00;
        mem_block2[i] <= 8'h00;
        mem_block3[i] <= 8'h00;
      end
    end 
    else if (we) 
        begin
            case (cs)
                4'b0001: mem_block0[word_address] <= wdata;
                4'b0010: mem_block1[word_address] <= wdata;
                4'b0100: mem_block2[word_address] <= wdata;
                4'b1000: mem_block3[word_address] <= wdata;
                default: ;
            endcase
        end
  end

  // Read block
  always_ff @(posedge clk or negedge rst) begin
    if (!rst) 
        begin
            rdata <= 8'h00;
            valid <= 1'b0;
        end 
    else if (re) 
        begin
            valid <= 1'b1;
                case (cs)
                    4'b0001: rdata <= mem_block0[word_address];
                    4'b0010: rdata <= mem_block1[word_address];
                    4'b0100: rdata <= mem_block2[word_address];
                    4'b1000: rdata <= mem_block3[word_address];
                    default: rdata <= 8'h00;
                endcase
    end 
    else 
    begin
      valid <= 1'b0;
    end
  end

endmodule
