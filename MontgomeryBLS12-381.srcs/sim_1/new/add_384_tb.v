module addsub384_tb();
    
parameter CLK_PERIOD = 10;

reg   [383:0]    iX, iY;
reg   [383:0]    oO_ref;
wire   [383:0]    oO;
wire carry;
reg carry_ref;

reg  ap_clk, ap_rst, ap_ce;
reg subtract;

localparam [383:0] N = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;

always #(CLK_PERIOD/2) ap_clk = ~ap_clk;

initial begin
        #0 ap_clk = 0; ap_rst = 1; ap_ce = 1;
        //wait 100ns for GSR(Global Set Reset) to be asserted -> this controls the system reset of the DSP in simulation
        #(CLK_PERIOD * 11) ap_rst = 0; subtract = 1'b0;
                    iX     = 384'hffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
                    iY     = 384'h000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001;
                    {carry_ref, oO_ref} = iX + iY;
        #(CLK_PERIOD * 11) ap_rst = 0; subtract = 1'b0;
                    iX     = 384'h14962FD97EC63D4CED9C4058C31782F21E3C01D65692F22D235664D97AAAA38325161FD16F864FCB6CCD29E427AF6005;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    {carry_ref, oO_ref} = iX + iY;  
        #(CLK_PERIOD*11) 
                    iX     = 384'h40C0FEEEDAE57E52C0DE2E774A0A2C9B9A9E30E75961CBFBBE9B5EE4D660858B67A1CD99521A90228E9FDDA5BE210A3;
                    iY     = 384'h11988fe592cae3aa9a793e85b519952d67eb88a9939d83c08de5476c4c95b6d50a76e6a609d104f1f4df1f341c341746;
                    {carry_ref, oO_ref} = iX + iY;  
        #(CLK_PERIOD * 11) ap_rst = 0; subtract = 1'b1;
                    iX     = 384'h19D0A34FD435EEAF6CBAAE764FDB6FD364F87478E28EA24ED1ED453733F9E0C1794F682BEC59672AD92404DC1026DB72;
                    iY     = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
                    {carry_ref, oO_ref} = iX - iY;  
        #(CLK_PERIOD*11) 
                    iX     = 384'h1A7A70EF0B194EBDF6119C0F13EC3F12AA9B98946D0E42E996DFF88976FC73138E9B039114C04C84FAA755635E4B9D5C;
                    iY     = 384'h1a0111ea397fe69a4b1ba7b6434bacd764774b84f38512bf6730d2a0f6b0f6241eabfffeb153ffffb9feffffffffaaab;
                    {carry_ref, oO_ref} = iX - iY; 
        #(CLK_PERIOD*11) $finish;
        
end

addsub384 DUT(ap_clk, ap_ce, ap_rst, 
              subtract,
              iX, iY,
              oO, carry);

endmodule
