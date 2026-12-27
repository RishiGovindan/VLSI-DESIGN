`timescale 1ns / 1ns
module parity #(parameter N = 8)
(
    input [N-1:0] A,
    output PARITY
);
    wire [N:0] int_par; // this is going to store the initial state of the odd parity checker which is 0 and going to driven by the ccircuits intermediate odd parity output stages ......
    assign int_par[0] = 1'b0; // initial state is 0 as an empyty set has even parity...
    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) 
        begin : stage
            assign int_par[i+1] = A[i] ^ int_par[i];
        end
    endgenerate
    assign PARITY = int_par[N];

endmodule