module alu(
    input logic signed [31:0] a,
    input logic signed [31:0] b,
    input logic[5:0] alu_control,
    output logic signed [31:0] result,
    output logic zero
);
// 6-bit Internal ALU Control Signals ({2'b00, alu_mod, funct3})
    typedef enum logic [5:0] {
        ALU_ADD    = 6'b00_0000,
        ALU_SUB    = 6'b00_1000,
        ALU_SLL    = 6'b00_0001,
        ALU_SLT    = 6'b00_0010,
        ALU_SLTU   = 6'b00_0011,
        ALU_XOR    = 6'b00_0100,
        ALU_SRL    = 6'b00_0101,
        ALU_SRA    = 6'b00_1101,
        ALU_OR     = 6'b00_0110,
        ALU_AND    = 6'b00_0111,
        ALU_PASS_B = 6'b00_1111
    } alu_ctrl_e;

    always_comb begin
        case (alu_control)
            ALU_ADD:    result = a + b;
            ALU_SUB:    result = a - b;
            ALU_SLL:    result = a << b[4:0];
            ALU_SLT:    result = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0;
            ALU_SLTU: result = ($unsigned(a) < $unsigned(b)) ? 32'd1 : 32'd0;
            ALU_XOR:    result = a ^ b;
            ALU_SRL:  result = $unsigned(a) >> b[4:0];
            ALU_SRA:    result = $unsigned($signed(a) >>> b[4:0]);
            ALU_OR:     result = a | b;
            ALU_AND:    result = a & b;
            ALU_PASS_B: result = b;
            default:      result = 32'b0; // Default case
        endcase
        assign zero = (result == 32'b0);
    end

endmodule
