module lsu (
    input  logic        clk,
    input  logic        mem_write,
    input  logic        mem_read,
    input  logic [2:0]  funct3,
    input  logic [31:0] addr,
    input  logic [31:0] w_data,
    output logic [31:0] r_data
);

    logic [3:0]  byte_en;
    logic [31:0] mem_w_data;
    logic [31:0] mem_r_data;

    assign mem_w_data = w_data << (addr[1:0] * 8);

    // 2. Generate 4-bit write strobe from funct3 and addr[1:0]
    always_comb begin
        byte_en = 4'b0000;
        if (mem_write) begin
            case (funct3[1:0])
                2'b00: byte_en = 4'b0001 << addr[1:0];          // SB
                2'b01: byte_en = addr[1] ? 4'b1100 : 4'b0011;   // SH
                2'b10: byte_en = 4'b1111;                       // SW
                default: byte_en = 4'b0000;
            endcase
        end
    end


    memory mem_inst (
        .clk       (clk),
        .mem_write (mem_write),
        .mem_read  (mem_read),
        .byte_en   (byte_en),
        .addr      (addr),
        .w_data    (mem_w_data),
        .r_data    (mem_r_data)
    );

    // Extract and sign/zero-extend read data
    logic [7:0]  selected_byte;
    logic [15:0] selected_half;

    always_comb begin
        case (addr[1:0])
            2'b00: selected_byte = mem_r_data[7:0];
            2'b01: selected_byte = mem_r_data[15:8];
            2'b10: selected_byte = mem_r_data[23:16];
            2'b11: selected_byte = mem_r_data[31:24];
            default: selected_byte = 8'b0;
        endcase

        selected_half = addr[1] ? mem_r_data[31:16] : mem_r_data[15:0];

        if (!mem_read) begin
            r_data = 32'b0;
        end else begin
            case (funct3)
                3'b000:  r_data = {{24{selected_byte[7]}}, selected_byte};  // LB
                3'b001:  r_data = {{16{selected_half[15]}}, selected_half}; // LH
                3'b010:  r_data = mem_r_data;                               // LW
                3'b100:  r_data = {24'b0, selected_byte};                   // LBU
                3'b101:  r_data = {16'b0, selected_half};                   // LHU
                default: r_data = 32'b0;
            endcase
        end
    end

endmodule
