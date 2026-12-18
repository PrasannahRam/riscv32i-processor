module cpu_tb;
    timeunit 10ns/1ps;
    logic clk=0, rstn=1;

    logic [31:0] tester_2;
    logic [31:0] instruction_test;
    logic [31:0] tester_1;

    cpu dut (
        .clk(clk),
        .rstn(rstn),
        .tester_2(tester_2),
        .instruction_test(instruction_test),
        .tester_1(tester_1)
    );

    localparam CLOCK_PERIOD = 10;
    initial forever begin
        #(CLOCK_PERIOD/2) clk <= ~clk;
    end

    initial begin
        $dumpfile("waveform.vcd"); $dumpvars(0, dut);
        // Initialize signals
        // #(CLOCK_PERIOD*2)
         @(posedge clk);
        #1 rstn <= 0;
        @(posedge clk);
        #1 rstn <= 1;

        $display("PC  Instruction  TESTER 1  TESTER 2");
        repeat(7) begin
            #3;
            $display("%d %h %h %h",dut.pc_out, dut.instruction_test, $signed(dut.tester_1),
            $signed(dut.tester_2));

            @(posedge clk);
        end


        #10 $finish;
    end
endmodule
