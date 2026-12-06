module and_gate (
    input A, // i didn't specify the port type so it is by default a wire (acts like a physical wire that that just carries the value tht is given to it).
    input B, // Same as above
    output Y
);
    assign Y = A & B;  // the assign keyword is  called as continous statement. and it means the Y is always eql to A AND B.
                       // so if A or B or Both changes then the y is automatically ccalculted and updated simultaneously.
                       // assign must be used for wire type of ports not with reg.
endmodule