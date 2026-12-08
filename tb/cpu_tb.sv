module cpu_tb;
    timeunit 10ns/1ps;
    logic clk=0, rstn=1;

    logic [31:0] immediate_test;

    cpu dut (
        .clk(clk),
        .rstn(rstn),
        .immediate_test(immediate_test)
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


        repeat(6) begin
            #1;
            $display("PC: %d, Immediate: %d", dut.pc_out, dut.immediate_test);
            @(posedge clk);
        end


        #10 $finish;
    end
endmodule
