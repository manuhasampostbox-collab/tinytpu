module mac_unit(
    input clk, rst_n, en, clr,
    input [7:0] a_in, b_in,
    output reg [7:0] a_out, b_out,
    output reg [31:0] acc
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc <= 32'b0; a_out <= 8'b0; b_out <= 8'b0;
        end else if (clr) begin
            acc <= 32'b0;
        end else if (en) begin
            acc <= acc + (a_in * b_in);
            a_out <= a_in; b_out <= b_in;
        end
    end
endmodule

module mac_array(
    input clk, rst_n, en, clr,
    input [63:0] a_bus, b_bus,
    output [2047:0] acc_bus
);
    wire [7:0] a_w [0:7][0:8];
    wire [7:0] b_w [0:8][0:7];
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : ROW
            assign a_w[i][0] = a_bus[(i*8)+7 : i*8];
            for (j = 0; j < 8; j = j + 1) begin : COL
                if (i == 0) assign b_w[0][j] = b_bus[(j*8)+7 : j*8];
                mac_unit cell (
                    .clk(clk), .rst_n(rst_n), .en(en), .clr(clr),
                    .a_in(a_w[i][j]), .b_in(b_w[i][j]),
                    .a_out(a_w[i][j+1]), .b_out(b_w[i+1][j]),
                    .acc(acc_bus[((i*8+j)*32)+31 : (i*8+j)*32])
                );
            end
        end
    endgenerate
endmodule
