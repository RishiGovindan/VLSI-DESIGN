module bus4;
    reg [15:0] w;
    reg [3:0]  u;

    initial begin
        w = 16'h5;
        $display("binary  : %b", w);
        $display("decimal : %d", w);
        $display("decimal0: %0d", w);     // the w is a 16 bit bus which means it can at maximum hold up to 65536 which MEANS 5 digits iif it is without %0d and simply %d then it keeps the space of the trailing digit and shows the digits and if we use %0d then it will just print number withut the preceeding spaces......
        $display("hex     : %h", w);
        $display("octal   : %o", w);
        $display("unset u : %b", u);

        w = 16'hABCD;
        $display("hex     : %h", w);
        $display("decimal0: %d", w);
        $display("decimal0: %0d", w);

        $finish;
    end
endmodule