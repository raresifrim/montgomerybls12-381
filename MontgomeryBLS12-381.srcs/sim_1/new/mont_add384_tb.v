`timescale 1ns / 1ps

module mont_add384_tb();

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
                    iX     = 384'hBB8C9E24960E7EFB8992A5A1CBC3A5DE75F335EE9324F5FA8D8A9DA5FBE14F9FCD1D2C02191AB76BB8F159102EB806C;
                    iY     = 384'hE0FABA2993238847F81D763FD6D273F1C3A291657ACB4AC286FF640A381415B22857F48EBBF0286EC45E59A454B1E50;
                    oO_ref = (iX + iY) % N;
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*20) ap_continue = 1; 
                    iX     = 384'hF2AA40EF024D1EB278749185CFC28C8335EE1E3661BAFC443A16071B49B56F182BE0384CC7DF2F89AF90B903BFE40CF;
                    iY     = 384'hA47D00A78AB1BE6B46DA2DBC530C4313191F547A94504AFDDA99EA9F0C733A015280AC53E3DD8E2EEE28D55C1B69BEC;
                    oO_ref = (iX + iY) % N;
        #(CLK_PERIOD*20); ap_continue = 0; ap_start = 1;
        $finish;
        
end

mont_add384 DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule