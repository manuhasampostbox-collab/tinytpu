module mac_unit(
    input clk, rst_n, en, clr,
    input  [7:0] a_in, b_in,
    output reg [7:0] a_out, b_out,
    output reg [31:0] acc
);
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc <= 0; a_out <= 0; b_out <= 0;
        end else if (clr) begin
            acc <= 0;
        end else if (en) begin
            acc   <= acc + (a_in * b_in);
            a_out <= a_in;
            b_out <= b_in;
        end
    end
endmodule

module mac_array(
    input clk, rst_n, en, clr,
    input  [63:0] a_bus, b_bus,
    output [2047:0] acc_bus
);
    wire [7:0] a_flat [0:71];
    wire [7:0] b_flat [0:71];
    genvar i, j;
    generate
        for (i = 0; i < 8; i = i + 1) begin : RA
            assign a_flat[i*9+0] = a_bus[(i*8)+7 : i*8];
        end
        for (j = 0; j < 8; j = j + 1) begin : CB
            assign b_flat[j] = b_bus[(j*8)+7 : j*8];
        end
        for (i = 0; i < 8; i = i + 1) begin : R
            for (j = 0; j < 8; j = j + 1) begin : C
                mac_unit cell (
                    .clk(clk), .rst_n(rst_n), .en(en), .clr(clr),
                    .a_in(a_flat[i*9+j]),   .b_in(b_flat[i*8+j]),
                    .a_out(a_flat[i*9+j+1]),.b_out(b_flat[(i+1)*8+j]),
                    .acc(acc_bus[((i*8+j)*32)+31 : (i*8+j)*32])
                );
            end
        end
    endgenerate
endmodule
