module comparator_ops #(parameter N = 4) (
    input  [N-1:0] A, B,
    output         EQ, GT, LT
);
    assign EQ = (A == B);
    assign GT = (A >  B);
    assign LT = (A <  B);
endmodule