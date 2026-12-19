module bus5;
    reg [3:0] a, b;

    initial begin
        a = 4'b1010;
        b = 4'b0110;
        $display("a & b   = %b", a & b);  // these ae all bit wise operator...... takes one bit at a time and does the required operation............
        $display("a | b   = %b", a | b);
        $display("a ^ b   = %b", a ^ b);
        $display("~a      = %b", ~a);
        $display("~(a&b)  = %b", ~(a & b));
        $display("a ~^ b  = %b", a ~^ b);
        $finish;
    end
endmodule