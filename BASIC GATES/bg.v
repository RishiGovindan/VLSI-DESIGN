module logic_gate
(
    input A,
    input B,
    output AND, OR, NOT, NOR, NAND, XOR, XNOR
);

    assign AND = A & B;
    assign OR = A | B;
    assign NOT = ~A;
    assign NOR = ~(A | B);
    assign NAND = ~(A & B);
    assign XOR = A ^ B;
    assign XNOR = ~(A ^ B);

endmodule