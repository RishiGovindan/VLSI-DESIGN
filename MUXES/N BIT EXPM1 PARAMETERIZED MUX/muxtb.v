`timescale 1ns/1ns
module mux_tb #(parameter w = 4, parameter n = 4)(); 

    reg [n*w-1:0] d;
    reg [$clog2(n)-1:0] sel;
    wire [w-1:0] y;
    integer errors;

    WNKMUX #(.W(w), .N(n)) MUX (.D(d), .SEL(sel), .Y(y)); 

    task check_pair(input [n*w-1:0] d_in, input [$clog2(n)-1:0] sel_in, input [w-1:0] exp_y);
    begin
        d = d_in;
        sel = sel_in;
        #10;
        if (y !== exp_y) 
        begin
        if (errors <= 10)
            $display("ERROR: D=%b SEL=%b Y=%b EXP_Y=%b",d_in ,sel_in, y, exp_y);
        errors = errors + 1;
        end      
        else
            $display("SUCCESS: D=%b SEL=%b Y=%b EXP_Y=%b",d_in ,sel_in, y, exp_y);
    end
    endtask
    initial 
    begin
        $dumpfile("mux_tb.vcd");
        $dumpvars(0, mux_tb);
        errors = 0;
        check_pair(16'hA5E1, 2'b11, 4'hA);
        check_pair(16'hx5E1, 2'b11, 4'bxxxx);
        check_pair(16'hA5E1, 2'bxx, 4'bxxxx);
        check_pair(16'hA5x1, 2'b11, 4'hA);
        $display("Test finished with %0d errors", errors);
        $finish;
    end
endmodule