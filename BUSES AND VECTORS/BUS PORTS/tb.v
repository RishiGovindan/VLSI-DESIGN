module swap_tb;
    reg  [7:0] x;
    wire [7:0] y;

    swap_nibbles dut (.din(x), .dout(y[3:0]));

    initial begin
        x = 8'hA5; #1; $display("x = %h  y = %h", x, y);
        x = 8'h3C; #1; $display("x = %h  y = %h", x, y);
        x = 8'h12; #1; $display("x = %h  y = %h", x, y);
        $finish;
    end
endmodule