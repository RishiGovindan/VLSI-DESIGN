module bit_4_tb();
    integer i;
    integer checks, errors;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] s;
    wire cout;
    reg [4:0] expected;
    bit_4 bit_4_adder(.A(a), .B(b), .CIN(cin), .S(s), .COUT(cout));
    initial
    begin
        $dumpfile("4bit.vcd");
        $dumpvars(1, bit_4_tb);
        checks = 0;
        errors = 0;
        for(i = 0; i < 512; i++)
        begin
            {a, b, cin} = i; #10;
            expected = a + b + cin;
            if({cout, s} !== expected)
                begin
                    $display("The output is not matching \na = %0d b = %0d cin = %0d got = %0d expected = %d..........\n", a, b, cin, {s ,cout}, expected);
                    errors = errors + 1;
                end
            checks = checks + 1;
        end
        $display("Total checks: %0d, Errors: %0d", checks, errors);
        $finish;
    end

endmodule