module bus6;
    reg [3:0] a;

    initial begin
        a = 4'b1011;
        $display("a=%b  &a=%b  |a=%b  ^a=%b  ~|a=%b", a, &a, |a, ^a, ~|a);

        a = 4'b1111;
        $display("a=%b  &a=%b  |a=%b  ^a=%b  ~|a=%b", a, &a, |a, ^a, ~|a);

        a = 4'b0000;
        $display("a=%b  &a=%b  |a=%b  ^a=%b  ~|a=%b", a, &a, |a, ^a, ~|a);

        a = 4'b0110;
        $display("a=%b  &a=%b  |a=%b  ^a=%b  ~|a=%b", a, &a, |a, ^a, ~|a);          // the multiple bit xor gate is a jst an odd parity checker and xnor is simply the even parity detector.....

        $finish;
    end
endmodule