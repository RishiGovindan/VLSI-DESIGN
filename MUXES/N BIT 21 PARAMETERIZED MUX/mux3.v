module mux3 #(parameter N = 4)
(
    input [N-1:0] D0, D1,
    input SEL,
    output reg [N-1:0] Y
);
    always @(*)
    begin
        case(SEL)
            1'b0: Y = D0;
            1'b1: Y = D1;
            default: Y = {N{1'bx}};  // {N{x}}
        endcase
    end
endmodule