`timescale 1ns/1ns
module cmparator_tb #(parameter n = 4)();
    reg [n-1:0] a, b;
    wire eq, gt, lt;
    integer checks, errors, i, j;
    reg ex_eq, ex_gt, ex_lt;

    cmparator #(.N(n)) cmp
    (
        .A(a),
        .B(b),
        .EQ(eq),
        .GT(gt),
        .LT(lt)
    );
    // used task as it can be used for validating corner and hand picked cases easily than a simple for Loop
    task check_pair(input [n-1:0] a_in, input [n-1:0] b_in);
    begin
            a = a_in;
            b = b_in;
            #1;
            ex_eq = (a_in == b_in);
            ex_gt = (a_in > b_in);
            ex_lt = (a_in < b_in);
            checks = checks + 1;
            if
            (
                (eq === 1'bx || eq === 1'bz ) ||
                (gt === 1'bx || gt === 1'bz ) ||
                (lt === 1'bx || lt === 1'bz ) ||
                ((eq + gt + lt) !== 1)
            )
            begin
                errors = errors + 1;
                if(errors <= 10)
                begin
                    $display("UNEXPECTED OUTPUT (OTHER THAN EXACTLY ONE || X || Z) STATE \na = %0d b = %0d eq = %b gt = %b lt = %b",a ,b ,eq, gt, lt);
                end
            end
            else if ((eq !== ex_eq) || (gt !== ex_gt) || (lt !== ex_lt))
            begin
                errors = errors + 1;
                if(errors <= 10)
                begin
                    $display("MISMATCHED OUPUT \na = %0d b = %0d eq = %b gt = %b lt = %b",a ,b ,eq, gt, lt);
                end
            end
    end // one end for task begin
    endtask // another one for task itself so 2 ends for tasks;
    initial
    begin
        checks = 0;
        errors = 0;
        i = 0;
        j = 0;
        $dumpfile("cmparator_tb.vcd");
        $dumpvars(0, cmparator_tb);
        for(i = 0; i < (1 << n); i = i + 1)
        begin
            for(j = 0; j < (1 << n); j = j + 1)
                check_pair(i,j);
        end
        $display("CHECKS = %0d ERRORS = %0d" , checks, errors);
        $finish;
    end
endmodule