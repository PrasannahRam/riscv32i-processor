module decoder (
    input  logic [31:0] instruction,

    output logic        pcSrc,
    output logic        sel_w_data,
    output logic        reg_write,
    output logic        sel_alu_a,
    output logic        sel_alu_b,
    output logic [5:0]  sel_alu_op,
    output logic        mem_to_reg_ctrl,
    output logic        branch,
    output logic        jump,
    output logic        branch_taken,
    output logic        mem_in,
    output logic        mem_out,
    output logic [2:0]  funct3
);

    logic [6:0] opcode;

    assign opcode = instruction[6:0];

    assign funct3 = instruction[14:12];     //currently used for lsu only,
                // can be used for alu operations as well(Find a way to optimize this)

    always_comb begin
        // Default values for all outputs (prevents latches)
        pcSrc           = 1'b0;
        sel_w_data      = 1'b0;
        reg_write       = 1'b0;
        sel_alu_a       = 1'b0;
        sel_alu_b       = 1'b0;
        sel_alu_op      = 6'b000000;
        mem_to_reg_ctrl = 1'b0;
        branch          = 1'b0;
        jump            = 1'b0;


        case (opcode)
            7'b0110011: begin // R-type ALU
                reg_write  = 1'b1;
                sel_alu_a  = 1'b0; // rs1
                sel_alu_b  = 1'b0; // rs2
                sel_alu_op = {2'b00, instruction[30], funct3};
                sel_w_data  = 1'b1;

            end

            7'b0010011: begin // I-type ALU
                reg_write  = 1'b1;
                sel_alu_a  = 1'b0; // rs1
                sel_alu_b  = 1'b1; // immediate
                // Pass bit 30 only for right shifts (srli vs srai)
                sel_alu_op = {2'b00, (funct3 == 3'b101) ? instruction[30] : 1'b0, funct3};
                sel_w_data  = 1'b1;
            end

            7'b1101111: begin // JAL
                reg_write  = 1'b1;
                sel_w_data  = 1'b0; // Write PC+4 to rd
                jump        = 1'b1;
            end

            7'b1100111: begin // JALR
                reg_write  = 1'b1;
                sel_w_data  = 1'b0; // Write PC+4 to rd
                jump        = 1'b1;
                pcSrc       = 1'b1; // rs1
            end

            7'b1100011: begin // Branches
                branch      = 1'b1;
                pcSrc       = 1'b0; // rs1
                sel_alu_a   = 1'b0; // rs1
                sel_alu_b   = 1'b0; // rs2
                branch_taken = ~funct3[0];
                sel_alu_op  = {2'b00, 2'b10, funct3[2:1]};
            end

            7'b0000011: begin // Load
                reg_write       = 1'b1;
                sel_alu_a       = 1'b0; // rs1
                sel_alu_b       = 1'b1; // immediate
                sel_alu_op      = 6'b000000; // ADD for address calculation
                mem_to_reg_ctrl = 1'b1; // Write memory data to rd
                mem_in          = 1'b0; // write to memory
                mem_out         = 1'b1; // Enable memory read
                sel_w_data      = 1'b1;
            end

            7'b0100011: begin // Store
                sel_alu_a       = 1'b0; // rs1
                sel_alu_b       = 1'b1; // immediate
                sel_alu_op      = 6'b000000; // ADD for address calculation
                mem_in          = 1'b1; // Enable memory write
                mem_out         = 1'b0; // Disable memory read
            end

            7'b0110111: begin // LUI
                reg_write  = 1'b1;
                sel_alu_b  = 1'b1; // Use immediate as second operand
                sel_alu_op = 6'b001111; // pass immediate through ALU
                mem_to_reg_ctrl = 1'b0; // Write ALU result to rd
                sel_w_data  = 1'b1;
            end

            7'b0010111: begin // AUIPC
                sel_alu_a  = 1'b1; // Use PC as first operand
                sel_alu_b  = 1'b1; // Use immediate as second operand
                sel_alu_op = 6'b000000; // ADD for PC + immediate
                reg_write  = 1'b1;
                mem_to_reg_ctrl = 1'b0; // Write ALU result to rd
                sel_w_data  = 1'b1;
            end

            default: begin
                sel_alu_op = 6'b111111; 
            end
        endcase
    end

endmodule
