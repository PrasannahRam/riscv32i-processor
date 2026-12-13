module cpu (
    input  logic clk, rstn,

    //Test
    output logic [31:0] tester_1,
    output logic [31:0] tester_2,
    output logic [31:0] instruction_test
);

    logic [31:0] instruction;
    logic [31:0] pc_out;

    processor processor_inst (
        .clk(clk),
        .rstn(rstn),
        .instruction(instruction),
        .pc_out(pc_out),
        .tester_1(tester_1),
        .tester_2(tester_2)
    );

    instr_mem instr_mem_inst (
        .addr(pc_out),
        .data(instruction)
    );

    assign instruction_test = instruction;
endmodule
