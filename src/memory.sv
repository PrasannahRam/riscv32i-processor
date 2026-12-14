module memory #(
    parameter int MEM_BYTES = 4096 // 4 KB
)(
    input  logic        clk,
    input  logic        mem_write,
    input  logic        mem_read,
    input  logic [3:0]  byte_en,   // 4-bit write mask (from funct3 & addr[1:0])
    input  logic [31:0] addr,
    input  logic [31:0] w_data,
    output logic [31:0] r_data
);

    localparam int MEM_WORDS = MEM_BYTES / 4;
    localparam int ADDR_BITS = $clog2(MEM_WORDS);

    logic [31:0] memory [MEM_WORDS];
    logic [ADDR_BITS-1:0] word_addr;

    assign word_addr = addr[ADDR_BITS+1 : 2];

    always_ff @(posedge clk) begin
        if (mem_write) begin
            if (byte_en[0]) memory[word_addr][7:0]   <= w_data[7:0];
            if (byte_en[1]) memory[word_addr][15:8]  <= w_data[15:8];
            if (byte_en[2]) memory[word_addr][23:16] <= w_data[23:16];
            if (byte_en[3]) memory[word_addr][31:24] <= w_data[31:24];
        end
    end

    assign r_data = mem_read ? memory[word_addr] : 32'b0;

endmodule
