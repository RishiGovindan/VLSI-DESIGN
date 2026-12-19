module bus2;
    reg [7:0] a;
    reg [3:0] f,l;
    reg [0:7] b;

    integer i;
    initial 
    begin
        a = 8'b10101010;
        f = a[7:4];
        l = a[4:1];
        $display("The value of a is %b", a);
        $display("The value of f is %b", f);
        $display("The value of l is %b", l);
        b = 8'b10101010;
        f = b[2:5];
        l = b[1:4];  // the order has to be along the direction of the bus not against the direction of the bus defined...............
        $display("The value of a is %b", a);
        $display("The value of f is %b", f);
        $display("The value of l is %b", l);
    end

endmodule