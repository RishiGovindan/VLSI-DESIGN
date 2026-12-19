The four width rules

Rule 1: storing into a narrower signal cuts bits from the left.

verilog
reg [3:0] x;
x = 8'hAB;        // x = B (the A is gone)

Rule 2: storing into a wider signal pads with zeros on the left (for unsigned values).

verilog
reg [7:0] wide;
wide = 4'b1011;   // wide = 0000_1011

Rule 3: in an assignment, the math is done at the width of the widest item, including the left-hand side.

verilog
reg [3:0] a, b, s4;
reg [4:0] s5;
s4 = a + b;       // done in 4 bits: the carry is lost
s5 = a + b;       // done in 5 bits: the carry survives

This is why {cout, sum} = a + b + cin works.

Rule 4: with no left-hand side, the width comes only from the operands. Inside $display or an if, nothing wider is available, so the carry is lost:

verilog
$display("%0d", a + b);    // done in 4 bits

This is why your direct $display lines and your c = ... lines gave different widths.

Bonus: unsized numbers are at least 32 bits. A plain 5 is a 32-bit value, which can silently widen an expression. That's why you always write the width, like 4'd5.

Try it

Create bus9.v:

verilog
module bus9;
    reg [3:0] a, b, s4;
    reg [4:0] s5;
    reg [7:0] wide;

    initial begin
        a = 4'd9; b = 4'd9;

        s4 = a + b;
        s5 = a + b;
        $display("s4 = %0d, s5 = %0d", s4, s5);

        s4 = (a + b) >> 1;
        s5 = (a + b) >> 1;
        $display("average in 4 bits = %0d, in 5 bits = %0d", s4, s5);

        wide = 4'b1011;
        $display("wide = %b", wide);

        wide = 12'hABC;
        $display("wide = %h", wide);

        $finish;
    end
endmodule

Predict the first two output lines on paper (9 + 9 = 18, and the 4-bit bus can only hold up to 15), then run it.

The second line is the classic "average of two numbers" bug. The same expression gives a wrong answer or a right one depending only on how wide the left-hand side is.

Check yourself
reg [3:0] q; q = 4'd15 + 4'd1; gives q = ?
reg [7:0] z; z = 4'b1111; gives z = ?

Send your predictions and answers, and then we'll do step 10: buses in ports and instances, which leads straight to your 4-bit adder. 🚀

okokook step 10

Quick answers for the step 9 checks, in case you want to compare later: q = 0 (16 doesn't fit in 4 bits, so it wraps) and z = 00001111 (padded with zeros). Now step 10.

Step 10: buses in ports and instances
1. Declaring bus ports

The range goes before the name, as with any bus:

verilog
module adder4 (
    input  [3:0] a, b,      // two 4-bit inputs
    input        cin,       // 1 bit: no range
    output [3:0] sum,
    output       cout
);

a and b share one range, because the range applies to every name after it on that line.

2. Connecting a bus: the widths should match
verilog
wire [3:0] x, y, s;
wire       carry;
adder4 u1 (.a(x), .b(y), .cin(1'b0), .sum(s), .cout(carry));

Each connection pairs a port with a signal. A 4-bit port gets a 4-bit signal.

If the widths don't match, Verilog doesn't stop you. It pads with zeros or cuts bits off the left, usually with only a warning (or nothing):

verilog
wire [7:0] data;
adder4 u2 (.a(data), ...);     // 8 bits into a 4-bit port: the top 4 bits are lost

Compile with iverilog -Wall to see these warnings. They're often a real bug.

3. You can connect more than whole signals
Connection	Example
A slice	.a(data[3:0])
A single bit	.cin(flag[2])
A constant	.cin(1'b0)
A concatenation	.b({2'b00, small})
verilog
adder4 u3 (.a(data[3:0]), .b(data[7:4]), .cin(1'b0), .sum(s), .cout(carry));

This adds the low half of data to the high half. Slicing is also how you connect four full adders inside adder4: a[0] goes to the first, a[1] to the next, and so on.

4. Leaving a port unconnected
verilog
adder4 u4 (.a(x), .b(y), .cin(1'b0), .sum(s), .cout());   // we don't need cout
An empty .cout() means "I don't use this output", and it's fine.
An input you leave out is undriven, so it floats as z and the design sees x. Tie it to a constant instead.
5. The driver rule still applies

A signal connected to an instance's output must be a wire. A signal connected to an input can be a reg or a wire. This is the same rule as before, now with vectors.

6. Named vs positional connections
verilog
adder4 u5 (.a(x), .b(y), .cin(c), .sum(s), .cout(co));   // named ✅
adder4 u6 (x, y, c, s, co);                              // positional: order must match the port list

Always use named. With positional connections, swapping two ports of the same width compiles fine and gives wrong results.

7. The misspelling trap

If you mistype a signal name in a connection, Verilog can quietly create a 1-bit wire with that name, and your bus gets connected to nothing useful. Put this at the top of your files to turn that into a compile error:

verilog
`default_nettype none
8. Preview: parameters

You can make a module's width adjustable, e.g. #(parameter N = 4), so one adder works for 4, 8 or 16 bits. We'll cover that after the ripple-carry adder.