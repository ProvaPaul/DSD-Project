module smart_parking_system(
    input clk,
    input reset,
    input [3:0] sw,          // 4 parking slots
    output [2:0] free_slots, // number of free slots
    output [15:0] cost_out   // total cost
);

// wires
wire [3:0] slot;
wire [7:0] time_count;
wire [15:0] cost;
wire [2:0] pc;
wire [2:0] state;

// module connections
slot_register SR(clk, sw, slot);
program_counter PC(clk, reset, pc);
control_unit CU(pc, state);

// enable counting only in COUNT state
wire enable = (state == 2);

time_counter TC(clk, enable, time_count);
cost_calculator CC(time_count, cost);
free_slots FS(slot, free_slots);

// output
assign cost_out = cost;

endmodule