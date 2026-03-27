`timescale 1ns/1ps
module tb_tinytpu;
    reg clk, rst_n, en, clr;
    reg [63:0] a_bus, b_bus;
    wire [2047:0] acc_bus;
    mac_array dut(clk, rst_n, en, clr, a_bus, b_bus, acc_bus);
    initial clk = 0;
    always #5 clk = ~clk;
    initial begin
        $dumpfile("tinytpu.vcd"); $dumpvars(0, tb_tinytpu);
        {rst_n, en, clr, a_bus, b_bus} = 0;
        #10 rst_n = 1; 
        #10 clr = 1; #10 clr = 0; 
        #10 a_bus = 64'h0807060504030201; b_bus = 64'h0101010101010101; en = 1;
        @(posedge clk); en = 0;
        repeat (30) @(posedge clk);
        $display("--- 8x8 TPU SCALING VERIFICATION ---");
        $display("Row 0, Col 0 (Expected 1): %d", acc_bus[31:0]);
        $display("Row 7, Col 0 (Expected 8): %d", acc_bus[((7*8+0)*32)+31 : (7*8+0)*32]);
        $finish;
    end
endmodule
