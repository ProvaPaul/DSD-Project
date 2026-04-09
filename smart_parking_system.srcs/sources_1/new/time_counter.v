module time_counter(
    input clk,
    input enable,
    output reg [7:0] time_count
);

always @(posedge clk) begin
    if(enable)
        time_count <= time_count + 1;
end

endmodule