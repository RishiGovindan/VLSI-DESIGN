`default_nettype none

module bus();

    reg [4:0] a;
    reg [5:0] b;
    reg [10:0] c;
    reg [3:0] w;
    reg [3:0] y;
    initial
    begin
    a = 5'b10011; // a = 19
    b = 6'b111000;  // b = 56
    $display("a + b = %b", a + b); 
    c = a + b;  // the result is 7 bit wide; 
    $display("c = %b", c);
    $display("a - b = %b", b - a); 
    c = b - a;
    $display("c = %b", c);
    $display("a - b = %b", a - b); // the res is -ve in decimal sooo, in binary  the result is 2ssss complement of the positive value;
    c = a - b;
    $display("c = %b", c);
    $display("a * b = %b", a * b);
    c = a * b; // c = 1064  which 11 bit wide {for multiplication the maximum width sum of the widths }
    $display("c = %b", c);    


    // shifting operations
    $display("a << 2 = %b", a << 2); // left shift by 2 bits meaning every bit is shifted left and gained a place valueof 2 soo it is simply obtained by multiplying by 2^2 = 4
    $display("b >> 3 = %b", b >> 3); 


    // imp !Comparison operations
    // > < <= >= == != === !== all compare them as unsigned numbers..
    $display("a > b = %b", a > b); // 0
    $display("a < b = %b", a < b); // 1
    $display("a >= b = %b", a >= b); // 0
    $display("a <= b = %b", a <= b); // 1

    // in verilog x is called unknown not don't care it is when a varible isn't driven by anything
    w = 4'bxxxx;
    y = 4'b1010;
    $display("w == y, %b", w == y);     // it can op x when it doesn't the knwo the value of a varible op = x
    $display("w === y, %b", w === y);   // here strict checking soo op = 0

    $display("w != y , %b", w != y);    // similarly
    $display("w !== y, %b", w !== y );
    $finish;
    end
endmodule