module free_slots(
    input [3:0] slot,
    output reg [2:0] free
);

integer i;

always @(*) begin
    free = 4;
    for(i=0;i<4;i=i+1) begin
        if(slot[i])
            free = free - 1;
    end
end

endmodule