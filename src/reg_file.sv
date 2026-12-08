module reg_file (
    input  logic        clk, rstn, write,
    input  logic [4:0]  rs1, rs2, rd,
    output logic [31:0] r_data1, r_data2,
    input  logic [31:0] w_data
);

    logic [31:0] regs [32];

    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            regs <= '{default: '0};
        else if (write && (rd != 5'd0))
            regs[rd] <= w_data;
    end

    assign r_data1 = (rs1 == 5'd0) ? 32'b0 : regs[rs1];
    assign r_data2 = (rs2 == 5'd0) ? 32'b0 : regs[rs2];

endmodule
