module instr_mem(
    input logic clk,
    input logic[31:0] addr,
    output logic[31:0] data
);

    logic [31:0] memory [256];

    initial begin
        $readmemh("program/program.hex", memory);
    end

    assign data = memory[addr[9:2]];  // Use bits [9:2] as byte addressing (4 bytes per instruction)

endmodule
