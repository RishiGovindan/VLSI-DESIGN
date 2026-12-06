`timescale 1ns/1ns
module half_adder_tb();
    reg a, b;
    wire apb, cout;
    half_adder hf1 (.A(a), .B(b), .APB(apb), .COUT(cout));
    initial 
    begin
        $dumpfile("half_adder_gtk.vcd");
        $dumpvars(0, half_adder_tb);
        $monitor("time = %0t a = %b b = %b a plus b = %b carry out = %b", $time, a, b, apb, cout);
        a = 0; b = 0; #1
        if (apb !== (a ^ b) || cout !== (a & b))  // there should be a bracket for a^b as there operator precedance is less than the comparison operator so the expression without the bracket will look like (apb !== a) ^ b which is not the intended expression
        $display("Test failed for a = %b b = %b at time = %0t", a, b, $time); #9
        a = 0; b = 1; #1
        if (apb !== (a ^ b) || cout !== (a & b))
        $display("Test failed for a = %b b = %b at time = %0t", a, b, $time); #9
        a = 1; b = 0; #1
        if (apb !== (a ^ b) || cout !== (a & b))
        $display("Test failed for a = %b b = %b at time = %0t", a, b, $time); #9
        a = 1; b = 1; #1
        if (apb !== (a ^ b) || cout !== (a & b))
        $display("Test failed for a = %b b = %b at time = %0t", a, b, $time); #9
        $finish;
    end
endmodule