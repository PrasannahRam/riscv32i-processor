module cpu_tb;
    timeunit 10ns/1ps;
    logic clk=0, rstn=1;

    logic [31:0] w_data_test;
    logic [31:0] instruction_test;
    logic [5:0] alu_op_test;

    cpu dut (
        .clk(clk),
        .rstn(rstn),
        .w_data_test(w_data_test),
        .instruction_test(instruction_test),
        .alu_op_test(alu_op_test)
    );

    localparam CLOCK_PERIOD = 10;
    initial forever begin
        #(CLOCK_PERIOD/2) clk <= ~clk;
    end

    initial begin
        $dumpfile("waveform.vcd"); $dumpvars(0, dut);
        // Initialize signals
        #(CLOCK_PERIOD*2)
         @(posedge clk);
        #1 rstn <= 0;
        @(posedge clk);
        #1 rstn <= 1;


        repeat(15) begin
            #3;
            // $display("Instruction: %h", dut.instruction_test);
            $display("ALU Op: %h", dut.alu_op_test);
            $display("PC: %d, W_DATA: %d", dut.pc_out, $signed(dut.w_data_test));
            @(posedge clk);
        end


        #10 $finish;
    end
endmodule
