module reg_file_tb;
    logic clk=0, rstn=1, write;
    logic [4:0] rs1, rs2, rd;
    logic [31:0] r_data1, r_data2, w_data;

    reg_file dut (
        .clk(clk),
        .rstn(rstn),
        .write(write),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .r_data1(r_data1),
        .r_data2(r_data2),
        .w_data(w_data)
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

        repeat(2) @(posedge clk);
        #1 rd = 5'd1;w_data = 32'd5;write <= 1;

        @(posedge clk);
        #1 rd = 5'd2;w_data = 32'd10;write <= 1;

        @(posedge clk);
        #1 rd = 5'd0;w_data = 32'd0;write <= 0;

        repeat(2) @(posedge clk);
        #1 rs1 = 1;rs2 = 2;
        repeat(2) @(posedge clk);

        #1 assert(r_data1 == 5) $display("WORKING....");
        else $error("r_data1 is %d not 5", r_data1);

        #1 assert(r_data2 == 10) $display("WORKING....");
        else $error("OH MY GOD!!!, r_data2 is %d not 10", r_data2);


        #10 $finish;
    end


endmodule
