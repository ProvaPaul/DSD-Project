module cost_calculator(
    input [7:0] time_count,
    output reg [15:0] cost
);

parameter RATE = 2;

always @(*) begin
    cost = time_count * RATE;
end

endmodule