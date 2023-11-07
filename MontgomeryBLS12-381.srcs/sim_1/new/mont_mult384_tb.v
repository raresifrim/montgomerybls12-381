`timescale 1ns / 1ps
//TESTBENCH FOR MONTGOMERY MULTIPLIER
module mont_mult384_k64_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*817) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #(CLK_PERIOD*817); ap_continue = 0; ap_start = 1;
        $finish;
        
end

mont_mult384_k64 DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule


module mont_mult384_k32_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*817) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #(CLK_PERIOD*817); ap_continue = 0; ap_start = 1;
        $finish;
        
end

mont_mult384_k32 DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule


module mont_mult384_dsp24_rp_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*500); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp24_rp DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule


module mont_mult384_dsp24_rs_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*900) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*900) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*900); ap_continue = 0; ap_start = 0;
        $finish;
        
end

mont_mult384_dsp24_rs DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule


module mont_mult384_dsp24_bram_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*950) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*950) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*950) ap_continue = 1; 
                    iX     = 384'h5D15A0404A9B0D3F0E30A6965C951A8E2E0CDBF22B4CBA20F4A4EADF440C3F02812F56BCBE570CD4AC6157D014238E9;
                    iY     = 384'h1061FDD1E20E5F0078AFFA22D2C065E8D4A066D2326EF059329978D6110DBC0946F0CDC1EC004CD2A512A6F2D47ECB31;
                    oO_ref = 384'h122FF87F14F1A7D725D07455062910ABEF9948DC3BBE70E36F16F3B37A0E1F389DC783D2FC837029ED594BBB97988688;
        #(CLK_PERIOD*950); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp24_bram DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule

module mont_mult384_dsp32_rp_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*500); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp32_rp DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule

module mont_mult384_dsp32_rs_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*600) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*600) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*600); ap_continue = 0; ap_start = 0;
        $finish;
        
end

mont_mult384_dsp32_rs DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule

module mont_mult384_dsp32_bram_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*650) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*650) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*650) ap_continue = 1; 
                    iX     = 384'h5D15A0404A9B0D3F0E30A6965C951A8E2E0CDBF22B4CBA20F4A4EADF440C3F02812F56BCBE570CD4AC6157D014238E9;
                    iY     = 384'h1061FDD1E20E5F0078AFFA22D2C065E8D4A066D2326EF059329978D6110DBC0946F0CDC1EC004CD2A512A6F2D47ECB31;
                    oO_ref = 384'h122FF87F14F1A7D725D07455062910ABEF9948DC3BBE70E36F16F3B37A0E1F389DC783D2FC837029ED594BBB97988688;
        #(CLK_PERIOD*650); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp32_bram DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule


module mont_mult384_dsp64_rs_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*500); ap_continue = 0; ap_start = 0;
        $finish;
        
end

mont_mult384_dsp64_rs DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule


module mont_mult384_dsp64_rp_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #10 ap_continue = 0;
        #(CLK_PERIOD*500) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        #(CLK_PERIOD*500); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp64_rp DUT(ap_clk, ap_rst, 
                 ap_ce, ap_start, ap_continue,
                 iX, iY,
                 ap_idle, ap_done, ap_ready,
                 oO, oO_valid);

endmodule

module mont_mult384_dsp64_bram_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0; 
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1;
        #(CLK_PERIOD*600) ap_continue = 1; 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*600) ap_continue = 1; 
                    iX     = 384'hB423B7A1618942CE0A0B8A0F57D00F4F8D49C4FC3C1D44B6193F0310A4FBB45765603FEEBA27C348AC72E207B91DFF7;
                    iY     = 384'hB724CAEF9EF5B5A867463D03F270A5C4718DD83CAAAE392D6BE19E1DB71279190F6182568B2EF52F497C19BD12F57BD;
                    oO_ref = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;  
        //#10 ap_continue = 0;
        #(CLK_PERIOD*600) ap_continue = 1; 
                    iX     = 384'h5D15A0404A9B0D3F0E30A6965C951A8E2E0CDBF22B4CBA20F4A4EADF440C3F02812F56BCBE570CD4AC6157D014238E9;
                    iY     = 384'h1061FDD1E20E5F0078AFFA22D2C065E8D4A066D2326EF059329978D6110DBC0946F0CDC1EC004CD2A512A6F2D47ECB31;
                    oO_ref = 384'h122FF87F14F1A7D725D07455062910ABEF9948DC3BBE70E36F16F3B37A0E1F389DC783D2FC837029ED594BBB97988688;
        #(CLK_PERIOD*600); ap_continue = 0; ap_start = 0;
        $finish;   
end

mont_mult384_dsp64_bram DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule


module mont_mult384_dsp_pipe_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;

reg  ap_clk, ap_rst, ap_ce, ap_start, ap_continue;
wire ap_idle, ap_done, ap_ready, oO_valid;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_start = 0; ap_continue = 0; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 10) ap_rst = 0;
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h0D447CE29CB5923C505ED1427730BB5D8A7535B98BD3E9154BF819B573331B78B93D68FF2E725C9339C13E272FAAD997;  
        #(CLK_PERIOD) ap_start = 1; ap_continue=1;
        #(CLK_PERIOD)
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    oO_ref = 384'h04C7C800D03360746099061DD7A74C399DAB66943A8AC7A7EEF8172C7C4CDF789970CE8B46B03AF1927F49D9B9C23855;  
        #(CLK_PERIOD*500);
        $finish;
        
end

mont_mult384_dsp_pipe #(.WORD_SIZE(64))
                      DUT(ap_clk, ap_rst, 
                          ap_ce, ap_start, ap_continue,
                          iX, iY,
                          ap_idle, ap_done, ap_ready,
                          oO, oO_valid);

endmodule