// the logic is simple u are given 2 number 
//when sig = 0 add and sig = 1subtract and that is it 
//for sub we use 2s complement of a number to achive that
// for sub the input b is taken ~b + 1; the Logic lies in xor gate as it acts like a not gate when one of the input is 1
// for add b is just b;
`timescale 1ns/1ns
module add_sub #(parameter N = 4)
(
    input wire [N-1: 0] A, B,
    input SIG,
    output [N-1:0] RESULT,
    output COUT
);
    //XOR GATE = NOT GATE WHEN one of its input is 1 and like aa buffer when one of its zero.
    wire [N-1:0] B_IN = B ^ {N{SIG}};
    n_bit_adder #(.N(N))add_sub_adder(.A(A), .B(B_IN), .CIN(SIG), .S(RESULT), .COUT(COUT));
endmodule