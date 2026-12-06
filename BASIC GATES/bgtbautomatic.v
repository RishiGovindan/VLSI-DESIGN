`timescale 1ns/1ps

module bgtbautomatic();
    reg a, b;
    wire AND, OR, NOT, NAND, NOR, XOR, XNOR;

    logic_gate lg(.A(a), .B(b), .AND(AND), .OR(OR), .NOT(NOT),
                  .NAND(NAND), .NOR(NOR), .XOR(XOR), .XNOR(XNOR));

    initial
    begin
        $dumpfile("bgdumbauto.vcd");
        $dumpvars(0, bgtbautomatic);

        a = 0; b = 0; #1;   // FOR THE OUTPUT TO SETTLE IN VERILOG SIMULATION AFTER THERE IS A CHANGE in the input signal the assign statement is put in work list that works out the assign order the initial prioratized soo the test always fails we want the output to reflect then the checing should be done.
        if (AND !== (a & b) || OR !== (a | b) || NOT !== ~a ||
            NAND !== ~(a & b) || NOR !== ~(a | b) ||
            XOR !== (a ^ b) || XNOR !== ~(a ^ b))
            $display("FAILED at t = %0t, a = %b, b = %b", $time, a, b);
        #9;

        a = 0; b = 1; #1;
        if (AND !== (a & b) || OR !== (a | b) || NOT !== ~a ||
            NAND !== ~(a & b) || NOR !== ~(a | b) ||
            XOR !== (a ^ b) || XNOR !== ~(a ^ b))
            $display("FAILED at t = %0t, a = %b, b = %b", $time, a, b);
        #9;

        a = 1; b = 0; #1;
        if (AND !== (a & b) || OR !== (a | b) || NOT !== ~a ||
            NAND !== ~(a & b) || NOR !== ~(a | b) ||
            XOR !== (a ^ b) || XNOR !== ~(a ^ b))
            $display("FAILED at t = %0t, a = %b, b = %b", $time, a, b);
        #9;

        a = 1; b = 1; #1;
        if (AND !== (a & b) || OR !== (a | b) || NOT !== ~a ||
            NAND !== ~(a & b) || NOR !== ~(a | b) ||
            XOR !== (a ^ b) || XNOR !== ~(a ^ b))
            $display("FAILED at t = %0t, a = %b, b = %b", $time, a, b);
        #9;

        $display("Test finished");
        $finish;
    end
endmodule
// We should automatically check for error not manually verify for errors Iin simulation.............
