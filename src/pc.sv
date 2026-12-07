module pc(
    input logic [31:0] pc_in,
    output logic [31:0] pc_out,
    inout logic clk,rst
);
    always_ff @(posedge clk or negedge rst) begin
        if (!rst) pc_out <= '0;
        else pc_out<=pc_in;
    end
endmodule
