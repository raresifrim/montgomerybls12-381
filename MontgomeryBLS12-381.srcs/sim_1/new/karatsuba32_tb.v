//TESTBENCH FOR KARATSUBA MULTIPLIER
module karat32_mult_tb();

parameter wI = 34;
parameter wO = 2 * wI;
parameter CLK_PERIOD = 10;


logic   ap_clk, ap_rst, ap_start;
logic   [wI-1:0]    iX;
logic   [wI-1:0]    iY;
logic   ap_idle, ap_done;
logic   [wO-1:0]    oO;

logic   [wI-1:0]    iX, iY;
logic   [wO-1:0]    oO_ref;
logic   [wO-1:0]    oO;
assign  #(CLK_PERIOD * 12) oO_ref = iX * iY; //we add a delay to compare real and expected value
                                             // this does not work properly if start/ready signals are not active all time
                                             //but for initial testing of correct output is enough

initial forever begin
    #(CLK_PERIOD/2) ap_clk = ~ap_clk; 
end

initial forever begin
    #(CLK_PERIOD) std::randomize(iX, iY);
end

initial
begin: sim_ctrl
    #0 ap_clk = 1; ap_rst = 1; ap_start = 0;
    #(CLK_PERIOD) ap_rst = 0; ap_start = 1;
    //these are some hardcoded values that we encounter in a real Montgomery multiplication
    //              iX = 64'h6ccd29e427af6005; 
    //              iY = 64'hf4df1f341c341746;
    //#(CLK_PERIOD) iX = 64'h25161fd16f864fcb;
    //              iY = 64'hf4df1f341c341746;
    //#(CLK_PERIOD) iX = 64'h235664d97aaaa383;
    //              iY = 64'hf4df1f341c341746;
    #(CLK_PERIOD*10);ap_start = 0;
    #(CLK_PERIOD*15);ap_start = 1;
    #(CLK_PERIOD*100);
    $finish;
end

karatsuba32 #(.wI(wI)) u_karat_mult (
             ap_clk, ap_rst, 
             ap_start,
             iX, iY,
             ap_done,
             oO);

endmodule