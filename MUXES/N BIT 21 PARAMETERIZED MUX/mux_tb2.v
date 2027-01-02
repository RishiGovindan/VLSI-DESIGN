module mux_tb #(parameter n = 4)();

    reg [n-1:0] d0, d1;
    reg sel;
    wire [n-1:0] y;
    integer errors;

    mux2 #(.N(n)) m (.D0(d0), .D1(d1), .SELECT(sel), .Y(y)); 

    task check_pair(input [n-1:0] d0_in, input [n-1:0] d1_in, input sel_in, input [n-1:0] exp_y);
    begin
        d0 = d0_in;
        d1 = d1_in;
        sel = sel_in;
        #10;
        if (y !== exp_y) 
        begin
        if (errors <= 10)
        begin
            $display("ERROR: D0=%b D1=%b SEL=%b Y=%b EXP_Y=%b",d0_in, d1_in, sel_in, y, exp_y);
            errors = errors + 1;
        end    
        end 
        else
        begin
            $display("SUCCESS: D0=%b D1=%b SEL=%b Y=%b EXP_Y=%b",d0_in, d1_in, sel_in, y, exp_y);
        end
    end
    endtask
    
    initial 
    begin
        $dumpfile("mux_tb2.vcd");
        $dumpvars(0, mux_tb);
        errors = 0;
        check_pair(4'b1111, 4'b1010, 1, 4'b1010); //S
        check_pair(4'b1111, 4'b1010, 0,  4'b1111);//S
        check_pair(4'bxx1x, 4'b1110, 1, 4'b1110); //S AS Y = xx1x
        check_pair(4'b1111, 4'b1010, 1'bx, 4'bxxxx); //S
        check_pair(4'b1zz1, 4'b0100, 1'b1, 4'bxxxx); //E
        $display("Test finished with %0d errors", errors);
        $finish;
    end
endmodule