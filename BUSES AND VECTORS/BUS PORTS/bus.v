module swap_nibbles (
    input  [7:0] din,
    output [7:0] dout
);
    assign dout = {din[3:0], din[7:4]};
endmodule