`timescale 1ns/1ns
`default_nettype none
module parity_tb #(parameter n = 8)();
    reg [n-1:0] a;
    wire parity;
    integer i;
    parity #(.N(n)) pa(.A(a), .PARITY(parity));
    integer checks, errors;
    initial
    begin
        checks = 0;
        errors = 0;
        $dumpfile("parity.vcd");
        $dumpvars(0, parity_tb);
        for(i = 0; i < (2**n); i = i + 1)
        begin
            a = i; #10;
            if(parity !== (^a))
            begin
                errors = errors + 1;
                if(errors <= 10)
                begin
                    $display("FAILED FOR \na = %b PARITY = %b EXPECTED = %b", a, parity, (^a));
                end
            end
            checks = checks + 1;
        end
        $display("CHECKS = %0d ERORRS = %0d", checks, errors);
        $finish;
    end
endmodule   