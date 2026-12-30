`timescale 1ns/1ns
module cmparator #(parameter N = 4)
(
    input [N-1:0] A, B,
    output EQ, GT, LT
);
    // carry inormation abt the numbers uptill a particular bitss
    wire [N:0] EQ_CHAIN;
    wire [N:0] GT_CHAIN;
    wire [N:0] LT_CHAIN;

    wire [N-1:0] EQ_BIT;
    wire [N-1:0] GT_BIT;
    wire [N-1:0] LT_BIT;

    assign EQ_CHAIN[N] = 1'b1;
    assign GT_CHAIN[N] = 1'b0;
    assign LT_CHAIN[N] = 1'b0;
    genvar i;
    generate
        for(i = N-1; i >= 0; i = i - 1)
            begin : bit_stage
                assign EQ_BIT[i] = (A[i] ~^B[i]); // checks the current BITS AND STORES THEIR RESULTS IN THESE EQ_BIT GT_BIT AND LT_BIT WIRES
                assign GT_BIT[i] = (A[i] & ~B[i]);
                assign LT_BIT[i] = (~A[i] & B[i]);

                // if the numbers were eql before this digit and the current bit is also eql we can say the the Numbers are eql upto this bit 
                assign EQ_CHAIN[i] = (EQ_CHAIN[i+1] & EQ_BIT[i]); 
                //if the numbers grter before this then WE DONT HAVE TO CHECK after hand ANNNNNNNNNDD
                //if the numbers were eql before this and at this bit they are grter meaning uptill now it is grterr
                assign GT_CHAIN[i] = (GT_CHAIN[i+1] | EQ_CHAIN[i+1] & GT_BIT[i]);
                // same logic as grter than
                assign LT_CHAIN[i] = (LT_CHAIN[i+1] | EQ_CHAIN[i+1] & LT_BIT[i]); 
            end
    endgenerate
    assign EQ = EQ_CHAIN[0];
    assign GT = GT_CHAIN[0];
    assign LT = LT_CHAIN[0];
endmodule