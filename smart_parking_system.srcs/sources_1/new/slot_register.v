module slot_register(
    input clk,
    input [3:0] sw,
    output reg [3:0] slot
);

always @(posedge clk)
    slot <= sw;

endmodule