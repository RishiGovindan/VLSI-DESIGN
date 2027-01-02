module WNKMUX #(parameter W = 4, parameter N = 4) //This generalization would not work for a 2:1 mux as sel line will  be 0 bit in that case the minimumit works for is selection line = 2 which n = = 4 below which it doesn't worl
(
    input [(N*W - 1):0] D,
    input [($clog2(N)-1):0] SEL,
    output reg [W-1:0] Y
);

    always @(*)
    begin
        Y = {W{1'bx}};
        if(^SEL === 1'bx)
            Y = {W{1'bx}};
        else if(SEL < N)
            Y = D[SEL*W+:W]; // SYNTAX : A[BASE+:WIDTH] == A[BASE + WIDTH - 1 : BASE] IMPLIES THAT  IT WILL GIVE U THE NEXT WIDHT TH BITS FROM THE BASE THAT IS THE THING REPRESENTED BY THE SYNTAX;
        else
            Y = {W{1'bx}};       
    end
endmodule
 // Y = D[SEL*W +: W] == D[ SEL*W + W - 1: SEL*W] WHY ONE IS SUBTRACTED ?? IT IS BECAUSE WE NEED TO INCLUDE THE BASE BIT (SELL*W) TOO.