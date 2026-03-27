`timescale 1ns/1ps
module tb_mac_unit;
    reg clk,rst_n,en,clr; reg [7:0] a,b;
    wire [31:0] acc; wire overflow;
    mac_unit #(.DATA_W(8),.ACC_W(32)) dut(.clk(clk),.rst_n(rst_n),.en(en),.clr(clr),.a(a),.b(b),.acc(acc),.overflow(overflow));
    initial clk=0; always #5 clk=~clk;
    integer p=0,f=0;
    task check; input [31:0] got,exp; input [79:0] lbl;
        if(got===exp) begin $display("  PASS | %s | %0d",lbl,got); p=p+1; end
        else begin $display("  FAIL | %s | got=%0d exp=%0d",lbl,got,exp); f=f+1; end
    endtask
    initial begin
        $dumpfile("tb_mac_unit.vcd"); $dumpvars(0,tb_mac_unit);
        {rst_n,en,clr,a,b}=0; @(posedge clk); #1; rst_n=1;
        $display("\n=== mac_unit testbench ===");
        en=1; a=3; b=4;   @(posedge clk); #1; check(acc,12,"3*4=12    ");
        a=5;  b=6;         @(posedge clk); #1; check(acc,42,"acc+30=42 ");
        en=0; clr=1;       @(posedge clk); #1; check(acc,0, "clr->0    "); clr=0;
        en=1; a=255; b=255;@(posedge clk); #1; check(acc,65025,"255*255 ");
        rst_n=0;           @(posedge clk); #1; check(acc,0, "rst->0    "); rst_n=1;
        $display("\n--- %0d passed, %0d failed ---",p,f);
        $finish;
    end
endmodule
