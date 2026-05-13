module votingmachine(input clk,
                 input rst,
                input mode,
                input button1,
                input button2,
                input button3,
                input button4,
                 output [7:0] leds);
  
  wire valid_vote1;
  wire valid_vote2;
  wire valid_vote3;
  wire valid_vote4;
  
  wire [7:0] cand1_vote_recvd;
  wire [7:0] cand2_vote_recvd;
  wire [7:0] cand3_vote_recvd;
  wire [7:0] cand4_vote_recvd;
  
  wire anyvalidvote;
  assign anyvalidvote = valid_vote1 | valid_vote2 | valid_vote3 | valid_vote4 ;
  
  buttoncontrol B1(.clk(clk),.rst(rst),.btn(button1),.valid_vote(valid_vote1));
  buttoncontrol B2(.clk(clk),.rst(rst),.btn(button2),.valid_vote(valid_vote2));
  buttoncontrol B3(.clk(clk),.rst(rst),.btn(button3),.valid_vote(valid_vote3));
  buttoncontrol B4(.clk(clk),.rst(rst),.btn(button4),.valid_vote(valid_vote4));
  
  
  votelogger VL(.clk(clk),.rst(rst),.mode(mode),.cand1_vote_valid(valid_vote1),.cand2_vote_valid(valid_vote2),.cand3_vote_valid(valid_vote3),.cand4_vote_valid(valid_vote4),.cand1_vote_recvd(cand1_vote_recvd),.cand2_vote_recvd(cand2_vote_recvd),.cand3_vote_recvd(cand3_vote_recvd),.cand4_vote_recvd(cand4_vote_recvd));
  
  
  modecontrol MC(.clk(clk),
                 .rst(rst),
                 .mode(mode),
                 .valid_vote_cast(anyvalidvote),
                 .cand1_vote(cand1_vote_recvd),
                 .cand2_vote(cand2_vote_recvd),
                 .cand3_vote(cand3_vote_recvd),
                 .cand4_vote(cand4_vote_recvd),
                 .cand1_button_press(valid_vote1),
                 .cand2_button_press(valid_vote2),
                 .cand3_button_press(valid_vote3),
                 .cand4_button_press(valid_vote4),
                 .leds(leds)
                  );
  
  
endmodule