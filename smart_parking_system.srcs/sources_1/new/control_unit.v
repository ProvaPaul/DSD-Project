module control_unit(
    input [2:0] pc,
    output reg [2:0] state
);

parameter IDLE=0, ENTRY=1, COUNT=2, EXIT=3;

always @(*) begin
    case(pc)
        0: state = IDLE;
        1: state = ENTRY;
        2: state = COUNT;
        3: state = EXIT;
        default: state = IDLE;
    endcase
end

endmodule