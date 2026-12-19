module bus1();
    reg [3:0] c, d, e, f;
    reg [7:0] g;
    reg [3:0] h; 
    initial
    begin
        c = 4'b1010;
        d = 4'd10;
        e = 4'o12;
        f = 4'hA;
        g = 8'hCA;
        $display("\nThe value of c is %b", c); // it converted everything into binary and displayed it in binary format
        $display("The value of d is %b", d);
        $display("The value of e is %b", e); // e is 6 bit wide so it will omit the 2 of it's MSB and display only the 4 bit..
        $display("The value of f is %b", f);
        $display("The value of g is %b", g);

        h = 4'hFA; // here the value of h is 4 bits but we are trying to store 8 bits into it so it will only take the last 4 bits of the value and store it into h
        $display("\nThe value of h is %b", h); // this is called bit cutoff

        $finish;
    end

endmodule