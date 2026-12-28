`timescale 1ns/1ns

module comp_tb #(parameter n = 4)();
    reg  [n-1:0] a, b;
    wire         eq, gt, lt;
    reg  [2:0]   expected;          // {eq, gt, lt}
    integer i, checks, errors;

    comparator_ops #(.N(n)) dut (.A(a), .B(b), .EQ(eq), .GT(gt), .LT(lt));

    initial begin
        checks = 0;
        errors = 0;
        for (i = 0; i < 2 ** (2*n); i = i + 1) begin
            {a, b} = i;
            if      (a == b) expected = 3'b100;    // eq
            else if (a >  b) expected = 3'b010;    // gt
            else             expected = 3'b001;    // lt
            #10;
            checks = checks + 1;
            if ({eq, gt, lt} !== expected) begin
                errors = errors + 1;
                if (errors <= 10)
                    $display("FAILED: a=%0d b=%0d got eq=%b gt=%b lt=%b", a, b, eq, gt, lt);
            end
        end
        $display("Total checks: %0d, Errors: %0d", checks, errors);
        $finish;
    end
endmodule