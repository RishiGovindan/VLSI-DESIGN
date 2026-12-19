module bit_4(
    input [3:0] A, B,
    input CIN,
    output [3:0] S,
    output COUT
);
    wire [3:1] c;
    full_adder fa1(.FA(A[0]), .FB(B[0]), .FCIN(CIN), .FSUM(S[0]), .FCOUT(c[1]));
    full_adder fa2(.FA(A[1]), .FB(B[1]), .FCIN(c[1]), .FSUM(S[1]), .FCOUT(c[2]));
    full_adder fa3(.FA(A[2]), .FB(B[2]), .FCIN(c[2]), .FSUM(S[2]), .FCOUT(c[3]));
    full_adder fa4(.FA(A[3]), .FB(B[3]), .FCIN(c[3]), .FSUM(S[3]), .FCOUT(COUT));

endmodule