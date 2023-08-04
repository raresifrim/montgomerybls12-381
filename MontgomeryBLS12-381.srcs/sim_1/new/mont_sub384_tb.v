`timescale 1ns / 1ps

module mont_sub384_tb();

parameter CLK_PERIOD = 10;
localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        #(CLK_PERIOD) ap_rst = 0; 
                    iX     = 384'h18A5D321664108952C50E30F9D430DCAC03F360228719C88AE935152BD280B74D2C59F1E77B90E26516DA175DD7E9FBF;
                    iY     = 384'h16D5859D4F23EEB128CD9A92B8F38917BF1D67552F0C7A2F7C52984A80244B33E50B4F9C635AB530BDA085A135188F56;
                    oO_ref = (iX + N - iY) % N;       
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*20) ap_continue = 1; 
                    iX     = 384'h29E23948D4E5A8F77F58618306BFB267A0AE4CE5901833C450DEFAA2C9C338E9F8FFFB57BE8B0968E2FE22464CDA9A6;
                    iY     = 384'h1882405F6F550F9E35650ACC679A19E5C0A657B660C49DEFB2B46B7F6E9F87021539D232991BD0963484AC82171BECE3;
                    oO_ref = (iX + N - iY) % N;       
        #(CLK_PERIOD*20); ap_continue = 0; ap_start = 1;
        $finish;
        
end

mont_sub384 DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule