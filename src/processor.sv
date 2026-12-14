module processor (
    input  logic clk, rstn,

    // Instruction fetch
    input  logic [31:0] instruction,
    output logic [31:0] pc_out,

    // Testing ports
    // output logic [31:0] immediate_test
    output logic [31:0] tester_1,
    output logic [31:0] tester_2

);

    logic [31:0] immediate;
    logic [31:0] r_data1, r_data2;
    logic [31:0] w_data;
    logic [31:0] pc_in;
    logic [31:0] mem_to_reg_data;
    logic [31:0] pc_in_a, pc_in_b;

    // Control signals
    logic pcSrc;
    logic sel_w_data;
    logic reg_write;
    logic sel_alu_a;
    logic sel_alu_b;
    logic mem_to_reg_ctrl;
    logic [5:0] sel_alu_op;
    logic branch;
    logic jump;
    logic branch_taken;
    logic mem_in, mem_out;
    logic [2:0] funct3;

    // ALU signals
    logic [31:0] alu_src_a, alu_src_b;
    logic [31:0] alu_result;
    logic alu_zero;

    // Memory signals
    logic [31:0] addr, w_data_mem, r_data_mem;

    immgen immgen_inst (
        .instruction(instruction),
        .immediate(immediate)
    );

    reg_file reg_file_inst (
        .clk(clk),
        .rstn(rstn),
        .write(reg_write),
        .rs1(instruction[19:15]),
        .rs2(instruction[24:20]),
        .rd(instruction[11:7]),
        .r_data1(r_data1),
        .r_data2(r_data2),
        .w_data(w_data)
    );

    pc pc_inst (
        .pc_in(pc_in),
        .pc_out(pc_out),
        .clk(clk),
        .rst(rstn)
    );

    alu alu_inst (
        .alu_control(sel_alu_op),
        .a(alu_src_a),
        .b(alu_src_b),
        .result(alu_result),
        .zero(alu_zero)
    );

    decoder decoder (
        .instruction(instruction),
        .pcSrc(pcSrc),
        .sel_w_data(sel_w_data),
        .reg_write(reg_write),
        .sel_alu_a(sel_alu_a),
        .sel_alu_b(sel_alu_b),
        .mem_to_reg_ctrl(mem_to_reg_ctrl),
        .sel_alu_op(sel_alu_op),
        .branch(branch),
        .jump(jump),
        .branch_taken(branch_taken),
        .mem_in(mem_in),
        .mem_out(mem_out),
        .funct3(funct3)
    );

    lsu lsu_inst (
        .clk(clk),
        .mem_write(mem_in),
        .mem_read(mem_out),
        .addr(alu_result),
        .w_data(w_data_mem),
        .r_data(r_data_mem),
        .funct3(funct3)
    );

    assign w_data_mem = r_data2;

    // ALU SRC 1
    assign alu_src_a = sel_alu_a ? pc_out : r_data1;

    // ALU SRC 2
    assign alu_src_b = sel_alu_b ? immediate : r_data2;

    // MEM_TO_REG
    assign mem_to_reg_data = mem_to_reg_ctrl ? r_data_mem : alu_result;

    // W_DATA MUX
    assign w_data = sel_w_data ? mem_to_reg_data : pc_out + 32'd4;

    //BRANCH & JUMP
    assign alu_zero = (alu_result == 32'd0);
    assign pc_in_a = pcSrc ? r_data1: pc_out;
    assign pc_in_b = ((branch && ~(alu_zero ^ branch_taken)) || jump ) ? immediate : 32'd4;
    assign pc_in = pc_in_a + pc_in_b;

    // Test
    assign tester_1 = w_data; // For testing, output the immediate value
    assign tester_2 = immediate; // For testing, output the ALU result

endmodule
