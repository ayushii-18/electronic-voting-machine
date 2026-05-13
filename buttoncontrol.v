module buttoncontrol(clk,rst,btn,valid_vote);
  input clk;
  input rst;
  input btn;
  output reg valid_vote;
  
  reg [30:0] counter;
  
  always @(posedge clk)
    begin
      if (rst) counter <= 0;
      else begin
        if (btn & counter < 11) counter <= counter + 1;
        else if (!btn) counter <= 0;
    end
    end  
  always @(posedge clk)
    begin
      if (rst) valid_vote <= 1'b0;
       else if (counter == 10) valid_vote <= 1'b1;
       else valid_vote <= 1'b0;
      
    end
endmodule