module cpu (
    input  logic clk, rstn,

    //Test
    output logic [31:0] tester_1,
    output logic [31:0] tester_2,
    output logic [31:0] instruction_test
);

    logic [31:0] instruction;
    logic [31:0] pc_out;

    logic mem_in, mem_out;
    logic [31:0] r_data_mem, w_data_mem;
    logic [31:0] mem_addr;
    logic [2:0] funct3;

    processor processor_inst (
        .clk(clk),
        .rstn(rstn),
        .instruction(instruction),
        .pc_out(pc_out),
        .tester_1(tester_1),
        .tester_2(tester_2),
        .funct3(funct3),
        .mem_addr(mem_addr),
        .mem_in(mem_in),
        .mem_out(mem_out),
        .r_data_mem(r_data_mem),
        .w_data_mem(w_data_mem)
    );

    instr_mem instr_mem_inst (
        .addr(pc_out),
        .data(instruction)
    );

    lsu lsu_inst (
        .clk(clk),
        .mem_write(mem_in),
        .mem_read(mem_out),
        .addr(mem_addr),
        .w_data(w_data_mem),
        .r_data(r_data_mem),
        .funct3(funct3)
    );

    assign instruction_test = instruction;
endmodule
