module bus();
    reg [3:0] a; // sooo count from the left no to the right no that is nUmber of bits the bus holds(count from 0 to 3)  or just use the formula [n:m] n-m+1 = no of bits
                 // the binary digits Of the bus can be accesed by assuming the left no as MSB and the right no as LSB 
                 // the MSB IS a[3], a[2], a[1], a[0] M(LSB)

    reg [0:3] b; // still the rules are same as above to identify the no of bits use the formual or count from 0 to 3
                 // MSB b[0], b[1], b[2], b[3] LSB
    initial 
    begin
    a = 4'b1001; // 4 represents the width of the number or the number of digits, b represents the type of nUmber here it is binary the proceeding number is the binary value we want to store into the reg
    $display("The value of a is %b", a);
    $display("The value of a[3] is %b", a[3]); //bit selection
    $display("The value of a[2] is %b", a[2]);
    $display("The value of a[1] is %b", a[1]); 
    $display("The value of a[0] is %b", a[0]);

    b = 4'b1010;
    $display("\nThe value of b is %b", b);
    $display("The value of b[0] is %b", b[0]);
    $display("The value of b[1] is %b", b[1]);
    $display("The value of b[2] is %b", b[2]);
    $display("The value of b[3] is %b", b[3]);  

    a[2] = 1'b1; // bit write
    b[2] = 1'b0;
    $display("\nThe value of a is %b", a);
    $display("\nThe value of b is %b", b);

 

    $finish
    end

endmodule