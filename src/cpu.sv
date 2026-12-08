module cpu (
    input  logic clk, rstn,

    //Test
    output logic [31:0] immediate_test
);

    logic [31:0] instruction;
    logic [31:0] pc_out;

    processor processor_inst (
        .clk(clk),
        .rstn(rstn),
        .instruction(instruction),
        .pc_out(pc_out),
        .immediate_test(immediate_test)
    );

    instr_mem instr_mem_inst (
        .addr(pc_out),
        .data(instruction)
    );

endmodule
