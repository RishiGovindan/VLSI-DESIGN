module bus7;
    reg [3:0] a;
    reg [1:0] b;
    reg [5:0] c;

    initial begin
        a = 4'b1100;
        b = 2'b01;

        $display("{a, b}      = %b", {a, b});  // just joins the a and b values together to form a 6 bit value
        $display("{b, a}      = %b", {b, a});
        $display("{2'b11, b}  = %b", {{2'b11}, b})  // u can curly braces or leave them out, both are same
        $display("{3{b}}      = %b", {3{b}}); // replicates the b value 3 times and joins them together to form a 6 bit value
        $display("{2{1'b1}, a}= %b", {{2{1'b1}}, a}); // replicates the 1'b1 value twice and then joins it with the syntax is {n{x}}..............

        {a, b} = 6'b101011;          // split a value across a and b
        $display("a = %b, b = %b", a, b);

        $finish;
    end
endmodule