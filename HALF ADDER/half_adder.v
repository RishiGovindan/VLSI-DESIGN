
`timescale 1ns/1ns
module half_adder(
    input A,
    input B,
    output APB,
    output COUT
);
    assign APB = A ^ B;
    assign COUT = A & B;
endmodule