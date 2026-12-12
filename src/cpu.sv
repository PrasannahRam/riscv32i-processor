module cpu (
    input  logic clk, rstn,

    //Test
    output logic [31:0] w_data_test,
    output logic [31:0] instruction_test,
    output logic [5:0] alu_op_test
);

    logic [31:0] instruction;
    logic [31:0] pc_out;

    processor processor_inst (
        .clk(clk),
        .rstn(rstn),
        .instruction(instruction),
        .pc_out(pc_out),
        .w_data_test(w_data_test),
        .alu_op_test(alu_op_test)
    );

    instr_mem instr_mem_inst (
        .addr(pc_out),
        .data(instruction)
    );

    assign instruction_test = instruction;
endmodule
