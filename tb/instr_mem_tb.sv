timeunit 1ns/1ps;

module instr_mem_tb;

logic [31:0] addr;
logic [31:0] data;
logic clk;

always #1 clk = ~clk;

instr_mem dut(.*);

initial begin
    $dumpfile("waveform.vcd");$dumpvars(0, dut);
    for (int k = 0; k < 1024; k+=4 ) begin
            addr = k;
            $display("Address: 0x%h, Data: %h", addr, data);
            #2;
        end
    $finish;
end;

endmodule
