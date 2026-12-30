`timescale 1ns/1ns
module n_bit_adder #(parameter N = 4)   // by default we are creating a 8 bit ripple carry adder we can always change this
(
    input [N:1] A, B,
    input CIN,
    output [N:1] S,
    output COUT    
);
    wire [N:0] C;
    assign C[0] = CIN;
    genvar i;
    generate
        for (i = 1; i < N + 1; i = i + 1) 
        begin : stage
            full_adder fa(.FA(A[i]), .FB(B[i]), .FCIN(C[i - 1]), .FSUM(S[i]), .FCOUT(C[i]));
        end
    endgenerate
    assign COUT = C[N];
endmodule