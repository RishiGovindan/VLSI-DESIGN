`timescale 1ns / 1ps
module tb();
    reg a, b;     // in design part we used A B Ports as wire as it reads what ever it is given to the and gate module(or they say the value driven to the design module) but here in the testbench we are the driver giving the module the value that it reads sooo we need the value of the inputs stored sooo we use reg Not wire.... 
    wire y;       // but the tb y is also a wire as we just need to see the value not store or do any procedural work soooo we still use wire 
    and_gate tg1(.A(a), .B(b), .Y(y));      // this is called module instantiation. we are instantiating the and_gate module in the testbench and giving it a name tg1. and we are connecting the ports of the design module to the signals in the testbench using named port mapping.
    initial         // the initial block is a block executed at time = 0 and xecuted only once. this is a procedural block
    begin
        $dumpfile("dumb.vcd");    // $ means this s a system task which means the simulation command. $dumpfile is used to dump the waveform in a file called dumb.vcd. this file can be opened in gtkwave to see the waveform.
        $dumpvars(0, tb);         // $dumpvars is used to dump the variables in the waveform. 0 means dump all the variables in the tb module and its submodules. tb is the name of the testbench module. if there is 1 instead of 0 then it will dump only the variables in the tb module and not its submodules. and if tere is 2 then it will dump the variables in the tb module and its one submodules deeper.
        $monitor("t = %0t a = %b b = %b y = %b", $time, a, b, y);  // $monitor will monitor and display it whenever a variable inside the () changes.
        a = 0; b = 0; #10;   // these are all procedural statements that assign each value to the signal and #10 is used as to advance the simn time by 10 ns.soo the the initial block waits for 10 ns after SSETTign both to it s value and immediately update the output as it is just a wire and done by ccontinous assignment.
        a = 0; b = 1; #10;   //   also we advance time to see the discrete time in simulation as the simulation doesn't advance itself toooo.. to simulate the rel life behviioour  of testing.
        a = 1; b = 0; #10;  // also remember tips :: the initial block alwAYS runs everything at t = 0ns if there weren't any #10
        a = 1; b = 1; #10;
        $finish;            // this tells the simulation to end the simulation 
    end
endmodule

// how to decide the port type :

//  if it driven