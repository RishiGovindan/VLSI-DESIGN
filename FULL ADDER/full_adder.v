`timescale 1ns/1ns
module full_adder(
    input FA, FB, FCIN,
    output FSUM, FCOUT  
);
    output FSUM1, FCOUT1, FCOUT2;  // the main ouput s and the inputs belogn to the port declration and the other intermediate outputs all are should be declared outside the port in side the module;
    half_adder ha1(
        .A(FA), 
        .B(FB), 
        .APB(FSUM1), 
        .COUT(FCOUT1)
    );
    half_adder ha2(
        .A(FSUM1),
        .B(FCIN),
        .APB(FSUM),
        .COUT(FCOUT2)
    );

    assign FCOUT = FCOUT1 | FCOUT2;

endmodule