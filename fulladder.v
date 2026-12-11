module fulladder (
    input a,
    input b,
    input cIn,
    output y,
    output cOut
);
    assign y = a ^ b ^ cIn;
    assign cOut = a & b | b & cIn | a & cIn;

endmodule
