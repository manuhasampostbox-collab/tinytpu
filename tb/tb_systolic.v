`timescale 1ns/1ps
module tb_systolic;
    reg clk, rst_n, en, clr;
    reg  [63:0] a_bus, b_bus;
    wire [2047:0] acc_bus;
    mac_array dut(clk, rst_n, en, clr, a_bus, b_bus, acc_bus);
    initial clk = 0;
    always #5 clk = ~clk;
    initial begin
        $dumpfile("systolic.vcd"); $dumpvars(0, tb_systolic);
        {rst_n, en, clr, a_bus, b_bus} = 0;
        #10 rst_n = 1;
        #10 clr = 1; #10 clr = 0;
        #10 a_bus = 64'h0807060504030201;
            b_bus = 64'h0101010101010101; en = 1;
        @(posedge clk); en = 0;
        repeat(25) @(posedge clk);
        $display("=== 8x8 SYSTOLIC ARRAY ===");
        $display("Cell(0,0): %0d (expect 1)", acc_bus[31:0]);
        $display("Cell(7,0): %0d (expect 8)", acc_bus[((7*8)*32)+31 : (7*8)*32]);
        $finish;
    end
endmodule
