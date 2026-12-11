//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

wire [5:0] doutput;
wire [5:0] dnextInput;
wire [5:0] dloadInput = load ? load_value : (en ? dnextInput : doutput);

genvar i;
generate
    for(i=0; i < 6; i = i+1) begin
        dff dflip (
        .d(dloadInput[i]),
        .clk(clk),
        .rst(rst),
        .q(doutput[i]));
    end
endgenerate 

wire isNotZero = doutput[5] | doutput[4] | doutput[3] | doutput[2] | doutput[1] | doutput[0];
assign dnextInput[0] = ~doutput[0] & isNotZero;
assign dnextInput[1] = (doutput[1] ^ ~doutput[0]) & isNotZero;
assign dnextInput[2] = (doutput[2] ^ (~doutput[1] & ~doutput[0])) & isNotZero;
assign dnextInput[3] = (doutput[3] ^ (~doutput[2] & ~doutput[1] & ~doutput[0])) & isNotZero;
assign dnextInput[4] = (doutput[4] ^ (~doutput[3] & ~doutput[2] & ~doutput[1] & ~doutput[0])) & isNotZero;
assign dnextInput[5] = (doutput[5] ^ (~doutput[4] & ~doutput[3] & ~doutput[2] & ~doutput[1] & ~doutput[0])) & isNotZero;

assign state = doutput;

endmodule