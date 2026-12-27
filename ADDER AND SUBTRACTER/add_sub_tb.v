    `timescale 1ns/1ns
module add_sub_tb #(parameter n = 8)();
    reg [n-1:0] a, b;
    reg sig;
    wire [n-1:0] result;
    wire cout;
    reg [n:0] expected;
    reg exp_cout;
    reg [n-1:0] exp_result;
    integer i,checks1, errors1,checks2, errors2;

    add_sub #(.N(n)) dut (.A(a), .B(b), .SIG(sig), .RESULT(result), .COUT(cout));


    initial 
    begin
        checks1 = 0;
        errors1 = 0;
        checks2 = 0;
        errors2 = 0;
        expected = 0;
        $dumpfile("add_sub_tb.vcd");
        $dumpvars(1, add_sub_tb);
        for(i = 0; i < 2 ** (2*n + 1); i = i + 1)
        begin
            {a, b, sig} = i; #10;
            // Method 1 of checking prone to error when the design and test bench both fails
            expected = a + (b ^ {n{sig}}) + sig;
            if({cout, result} !== expected)
                begin
                    $display("METHOD 1: The output is not matching \na = %0d b = %0d sig = %0d got = %0d expected = %0d..........\n", a, b, sig, {cout, result}, expected);           // THIS AY CHECKING IS not secure if both design and tb have the same wrong logic;
                    errors1 = errors1 + 1;
                end
            // Method 2 
            if(sig)
            begin
                exp_result = a - b;
                exp_cout = (a >= b);
            end
            else
            begin
                {exp_cout, exp_result} = a + b;
            end
            if(result !== exp_result || cout !== exp_cout)
                begin
                    errors2 = errors2 + 1;
                    $display("METHOD 2: The output is not matching \na = %0d b = %0d sig = %0d got = %0d expected = %0d..........\n", a, b, sig, {cout, result}, {exp_cout, exp_result});
                end

            checks1 = checks1 + 1;
            checks2 = checks2 + 1;
        end
        $display("Total Checks METHOD 1: %0d, Errors Method 1: %0d", checks1, errors1);
        $display("Total Checks METHOD 2: %0d, Errors Method 2: %0d", checks2, errors2);
        $finish;
    end
endmodule