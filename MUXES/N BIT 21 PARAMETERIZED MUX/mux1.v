module n_bit_parameterized_21mux1 #(parameter N = 4)
(
    input [N-1:0] D0, D1,
    input SEL,
    output [N-1:0] Y
);
    wire [N-1:0] term_1, term_2; 
    genvar i;
    generate
        for (i = 0; i < N ; i = i + 1)
        begin : per_bit_mux
            assign term_1[i] = (D0[i] & (~SEL));
            assign  term_2[i] = (D1[i] & SEL);
            assign Y[i] = (term_1[i] | term_2[i]);
        end
    endgenerate
endmodule