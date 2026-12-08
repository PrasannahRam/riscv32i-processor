module processor (
    input  logic clk, rstn,

    // Instruction fetch
    input  logic [31:0] instruction,
    output logic [31:0] pc_out,

    // Testing port
    output logic [31:0] immediate_test
);

    logic [31:0] immediate;
    logic [31:0] r_data1, r_data2;
    logic [31:0] pc_in;

    immgen immgen_inst (
        .instruction(instruction),
        .immediate(immediate)
    );

    reg_file reg_file_inst (
        .clk(clk),
        .rstn(rstn),
        .write(1'b0), // No write in this example
        .rs1(instruction[19:15]),
        .rs2(instruction[24:20]),
        .rd(instruction[11:7]),
        .r_data1(r_data1),
        .r_data2(r_data2),
        .w_data(32'b0) // No write data in this example
    );

    // adder adder_inst (
    //     .a(pc_out),
    //     .b(immediate),
    //     .sum(pc_in)
    // );

    pc pc_inst (
        .pc_in(pc_in),
        .pc_out(pc_out),
        .clk(clk),
        .rst(rstn)
    );

    assign immediate_test = immediate;

    //temp
    always_comb begin
        pc_in = pc_out + 4; // Simple increment for testing
    end

endmodule
