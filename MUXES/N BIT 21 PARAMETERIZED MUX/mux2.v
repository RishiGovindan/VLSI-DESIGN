`timescale 1ns/1ns

module n_bit_parameterized_21mux2 #(parameter N = 4) (
    input  wire [N-1:0] D0,
    input  wire [N-1:0] D1,
    input  wire         SELECT,
    output wire [N-1:0] Y
);
    wire [N-1:0] C_SEL = {N{~SELECT}};
    wire [N-1:0] SEL   = {N{SELECT}};

    assign Y = (D0 & C_SEL) | (D1 & SEL);
endmodule