//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

wire [5:0] fulladderCarry;
wire [5:0] fulladderOutput;
wire [5:0] doutput;
wire stateReset;

genvar i;
generate
    fulladder fullAdd0 (
        .a(0),
        .b(doutput[0]),
        .cIn(en),
        .y(fulladderOutput[0]),
        .cOut(fulladderCarry[0])      
    ); 
    
    for (i = 1; i < 6; i = i + 1) begin
        fulladder fullAdd0 (
        .a(0),
        .b(doutput[i]),
        .cIn(fulladderCarry[i-1]),
        .y(fulladderOutput[i]),
        .cOut(fulladderCarry[i])      
    ); 
    end
    
    for (i = 0; i < 6; i = i + 1) begin
        dff dflip (
        .d(fulladderOutput[i]),
        .clk(clk),
        .rst(rst | stateReset),
        .q(doutput[i]));
    end
    
endgenerate
    
assign stateReset = doutput== 6'b111100;

assign state = doutput;
   
endmodule




