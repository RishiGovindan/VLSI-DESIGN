module bgtb();
    reg a, b;
    wire AND, OR, NOT, NAND, NOR, XOR, XNOR;

    logic_gate lg(.A(a), .B(b), .AND(AND), .OR(OR), .NOT(NOT), .NAND(NAND), .NOR(NOR), .XOR(XOR), .XNOR(XNOR));
    initial
    begin   
        $dumpfile("bgdumb.vcd");
        $dumpvars(0, bgtb);
        $monitor("t = %0t, a = %b, b = %b , and = %b, or = %b, not = %b, nor = %b, nand = %b, xor = %b, xnor = %b", $time, a, b, AND, OR, NOT, NOR, NAND,XOR, XNOR);
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;
        $finish;
    end
endmodule