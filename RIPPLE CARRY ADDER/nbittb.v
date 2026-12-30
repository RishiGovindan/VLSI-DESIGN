module bit_n_tb #(parameter n = 8)();
    integer i;
    integer checks, errors;
    reg [n-1:0] a, b;
    reg cin;
    wire [n-1:0] s;
    wire cout;
    reg [n:0] expected;
    n_bit_adder #(.N(n)) bit_n_adder(.A(a), .B(b), .CIN(cin), .S(s), .COUT(cout));
    initial
    begin
        $dumpfile("nbit.vcd");
        $dumpvars(1, bit_n_tb);
        checks = 0;
        errors = 0;
        for(i = 0; i < (2 ** (2*n + 1)); i = i + 1)
        begin
            {a, b, cin} = i; #10;
            expected = a + b + cin;
            if({cout, s} !== expected)
                begin
                    $display("The output is not matching \na = %0d b = %0d cin = %0d got = %0d expected = %d..........\n", a, b, cin, {cout, s}, expected);
                    errors = errors + 1;
                end
            checks = checks + 1;
        end
        $display("Total checks: %0d, Errors: %0d", checks, errors);
        $finish;
    end

endmodule