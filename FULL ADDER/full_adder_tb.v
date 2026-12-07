`timescale 1ns/1ns

module full_adder_tb();
    integer errors; // new thing just calculating how Many errors are there    
    integer ia, ib, ic; // for method 3 of the truth table
    integer i; // for method 1 and 2
    reg fa, fb, fcin;
    wire fsum, fcout;
    reg exp_sum, exp_cout;
    full_adder fa1(.FA(fa), .FB(fb), .FCIN(fcin), .FSUM(fsum), .FCOUT(fcout));

    initial errors = 0;
    initial 
    begin
        $dumpfile("full_adder_gtk.vcd");
        $dumpvars(0, full_adder_tb);

        // Method 1: 
        $display("METHOD 1 : \n");
        for (i = 0; i <= 7 ; i = i + 1) 
        begin
            { fa, fb, fcin } = i; #1;
            $display("t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b", $time, fa, fb, fcin, fsum, fcout);
            if (fsum !== (fa^fb^fcin) || fcout !== ((fa & fb) | (fb & fcin) | (fcin & fa)))
            begin
                $display("TEST FAILED FOR t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b", $time, fa, fb, fcin, fsum, fcout);
                errors = errors + 1;
            end
            #9;
        end

        // Method 2 : just the diff waazy of comparing the outputs
        $display("\nMETHOD 2 : \n");
        for (i = 0; i <= 7 ; i = i + 1) 
        begin
            { fa, fb, fcin } = i; #1;
            { exp_cout, exp_sum } = fa + fb + fcin;
            $display("t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b", $time, fa, fb, fcin, fsum, fcout);
            if (fsum !== exp_sum || fcout !== exp_cout)
            begin
                $display("TEST FAILED FOR t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b", $time, fa, fb, fcin, fsum, fcout);
                errors = errors + 1;
            end
            #9;
        end

        // Method 3 : the diff way of writing the input of truth table : 
        $display("\nMETHOD 3 : \n"); 
        for (ia = 0; ia <= 1; ia = ia + 1)
            for (ib = 0; ib <= 1; ib = ib + 1)
                for (ic = 0; ic <= 1; ic = ic + 1)
                begin
                    fa = ia; fb = ib; fcin = ic;
                    {exp_cout, exp_sum} = fa + fb + fcin;
                    #1;
                    $display("t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b",
                            $time, fa, fb, fcin, fsum, fcout);
                    if (fsum !== exp_sum || fcout !== exp_cout)
                    begin
                        $display("TEST FAILED FOR t = %0t, a = %b, b = %b, cin = %b, sum = %b, cout = %b", $time, fa, fb, fcin, fsum, fcout);
                        errors = errors + 1;
                    end
                    #9;
                end

        if(errors == 0) $display("ALL TESTS PASSED");
        else $display("Errors = %0d", errors);
        $finish;
    end

endmodule